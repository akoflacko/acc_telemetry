//! `.acclap`: one lap in a file, to share references.
//!
//! Layout: the 6 bytes `ACCLAP`, the format version as `u16` little endian,
//! then zstd(protobuf `acc.lap.v1.LapFile`). Readers reject other magic and
//! newer versions; the version is repeated inside the message.

use prost::Message as _;

use crate::pb::{self, lap};
use crate::recorder::{LapFlags, RecordedLap, SessionMeta};
use crate::store::{SessionSource, Store, laps::now_utc};

pub const MAGIC: &[u8; 6] = b"ACCLAP";
pub const FORMAT_VERSION: u16 = 1;
const ZSTD_LEVEL: i32 = 15;

/// `.acclap` errors.
#[derive(Debug, thiserror::Error)]
pub enum AcclapError {
    #[error("not an .acclap file")]
    BadMagic,
    #[error(".acclap format version {0} is newer than this app supports ({FORMAT_VERSION})")]
    UnsupportedVersion(u16),
    #[error("corrupt .acclap file: {0}")]
    Corrupt(String),
    #[error("the lap is from {found}, not {expected}")]
    WrongTrack { expected: String, found: String },
    #[error("lap {0} not found")]
    NotFound(i64),
    #[error(transparent)]
    Store(#[from] crate::store::StoreError),
}

/// Encodes a lap file.
///
/// # Panics
/// Never: zstd on an in-memory buffer cannot fail.
#[must_use]
pub fn encode(file: &lap::LapFile) -> Vec<u8> {
    let mut out = Vec::with_capacity(1024);
    out.extend_from_slice(MAGIC);
    out.extend_from_slice(&FORMAT_VERSION.to_le_bytes());
    out.extend(zstd::encode_all(file.encode_to_vec().as_slice(), ZSTD_LEVEL).expect("in-memory zstd"));
    out
}

/// Decodes a lap file.
///
/// # Errors
/// See [`AcclapError`].
pub fn decode(bytes: &[u8]) -> Result<lap::LapFile, AcclapError> {
    if bytes.len() < 8 || &bytes[..6] != MAGIC {
        return Err(AcclapError::BadMagic);
    }
    let version = u16::from_le_bytes([bytes[6], bytes[7]]);
    if version > FORMAT_VERSION || version == 0 {
        return Err(AcclapError::UnsupportedVersion(version));
    }
    let raw = zstd::decode_all(&bytes[8..]).map_err(|e| AcclapError::Corrupt(e.to_string()))?;
    let file = lap::LapFile::decode(raw.as_slice()).map_err(|e| AcclapError::Corrupt(e.to_string()))?;
    let n = file.samples.as_ref().map_or(0, |s| s.t_ms.len());
    if file.track.is_empty() || n < 10 {
        return Err(AcclapError::Corrupt("no track or no samples".into()));
    }
    Ok(file)
}

/// Builds the file of stored lap `lap_id`.
///
/// # Errors
/// Missing lap or database errors.
pub fn export(store: &Store, lap_id: i64) -> Result<Vec<u8>, AcclapError> {
    let lap = store.lap(lap_id)?.ok_or(AcclapError::NotFound(lap_id))?;
    let samples = store
        .lap_samples(lap_id)
        .map_err(|e| AcclapError::Corrupt(e.to_string()))?
        .ok_or(AcclapError::NotFound(lap_id))?;
    Ok(encode(&lap::LapFile {
        format_version: u32::from(FORMAT_VERSION),
        track: lap.track,
        car_model: lap.car_model,
        lap_time_ms: lap.lap_time_ms.unwrap_or_default(),
        sector_ms: lap.sector_ms,
        conditions: Some(lap.conditions),
        recorded_at: lap.recorded_at,
        setup_name: lap.setup_name.unwrap_or_default(),
        note: lap.note.unwrap_or_default(),
        track_length_m: lap.track_length_m,
        is_valid: lap.flags.valid,
        samples: Some(samples),
        driver: String::new(),
    }))
}

/// Result of an import.
#[derive(Debug, Clone, PartialEq)]
pub struct Imported {
    pub lap_id: i64,
    /// Set when the car differs from the one expected.
    pub warning: Option<String>,
}

/// Stores the lap of `bytes` as an imported reference. The track must be
/// `expected_track`; a different car is accepted with a warning.
///
/// # Errors
/// Malformed file, wrong track, database errors.
pub fn import(
    store: &mut Store,
    bytes: &[u8],
    expected_track: &str,
    expected_car: Option<&str>,
) -> Result<Imported, AcclapError> {
    let file = decode(bytes)?;
    if file.track != expected_track {
        return Err(AcclapError::WrongTrack { expected: expected_track.to_owned(), found: file.track });
    }
    let warning = expected_car
        .filter(|car| *car != file.car_model)
        .map(|car| format!("reference car {} differs from {car}: compare with care", file.car_model));
    let conditions = file.conditions.unwrap_or_default();
    let samples = file.samples.unwrap_or_default();
    let meta = SessionMeta {
        track: file.track.clone(),
        car_model: file.car_model.clone(),
        session_type: pb::SessionType::try_from(conditions.session).unwrap_or_default(),
        session_index: 0,
        sector_count: file.sector_ms.len() as i32,
    };
    let session = store.insert_session(&meta, SessionSource::Import)?;
    let lap = RecordedLap {
        lap_number: 1,
        lap_time_ms: (file.lap_time_ms > 0).then_some(file.lap_time_ms),
        sector_ms: file.sector_ms,
        flags: LapFlags { valid: file.is_valid, complete: true, ..LapFlags::default() },
        conditions,
        track_length_m: file.track_length_m,
        samples,
    };
    let lap_id = store.insert_lap(session, &lap)?;
    let note = if file.note.is_empty() {
        format!("imported {}", now_utc())
    } else {
        format!("{} (imported)", file.note)
    };
    store.set_lap_notes(lap_id, Some(&file.setup_name), Some(&note))?;
    Ok(Imported { lap_id, warning })
}

/// Which lap to compare against.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum ReferenceChoice {
    /// The best own lap of the track + car (default).
    Best,
    /// A specific lap (own or imported).
    Lap(i64),
}

impl ReferenceChoice {
    /// Settings representation: `best` or `lap:<id>`.
    #[must_use]
    pub fn to_setting(self) -> String {
        match self {
            Self::Best => "best".into(),
            Self::Lap(id) => format!("lap:{id}"),
        }
    }

    #[must_use]
    pub fn from_setting(s: &str) -> Self {
        s.strip_prefix("lap:").and_then(|id| id.parse().ok()).map_or(Self::Best, Self::Lap)
    }
}

/// The reference lap id for `track` + `car`, if one exists. A chosen lap of
/// another track falls back to the best lap.
///
/// # Errors
/// Database errors.
pub fn resolve_reference(
    store: &Store,
    track: &str,
    car: &str,
    choice: ReferenceChoice,
) -> Result<Option<i64>, AcclapError> {
    if let ReferenceChoice::Lap(id) = choice
        && store.lap(id)?.is_some_and(|l| l.track == track)
    {
        return Ok(Some(id));
    }
    Ok(store.best_lap(track, car)?.map(|l| l.id))
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::store::LapFilter;

    fn store() -> Store {
        crate::reports::tests_support::store_with_mock_session()
    }

    #[test]
    fn export_import_roundtrip() {
        let mut store = store();
        let best = store.best_lap("monza", "porsche_992_gt3_r").unwrap().unwrap();
        store.set_lap_notes(best.id, Some("baseline"), Some("good lap")).unwrap();
        let bytes = export(&store, best.id).unwrap();
        assert_eq!(&bytes[..6], b"ACCLAP");
        assert_eq!(u16::from_le_bytes([bytes[6], bytes[7]]), 1);

        let file = decode(&bytes).unwrap();
        assert_eq!((file.track.as_str(), file.car_model.as_str()), ("monza", "porsche_992_gt3_r"));
        assert_eq!(file.lap_time_ms, best.lap_time_ms.unwrap());
        assert_eq!(file.sector_ms, best.sector_ms);
        assert_eq!(file.samples.as_ref().unwrap(), &store.lap_samples(best.id).unwrap().unwrap());

        let imported = import(&mut store, &bytes, "monza", Some("porsche_992_gt3_r")).unwrap();
        assert_eq!(imported.warning, None);
        let lap = store.lap(imported.lap_id).unwrap().unwrap();
        assert_eq!(lap.source, SessionSource::Import);
        assert_eq!(lap.lap_time_ms, best.lap_time_ms);
        assert_eq!(lap.setup_name.as_deref(), Some("baseline"));
        assert_eq!(store.lap_samples(imported.lap_id).unwrap(), store.lap_samples(best.id).unwrap());
        // An imported lap never becomes the own best or an own lap.
        assert_eq!(store.best_lap("monza", "porsche_992_gt3_r").unwrap().unwrap().id, best.id);
        let own = store.laps(&LapFilter { own_only: true, ..LapFilter::default() }).unwrap();
        assert!(own.iter().all(|l| l.id != imported.lap_id));
    }

    #[test]
    fn import_checks() {
        let mut store = store();
        let best = store.best_lap("monza", "porsche_992_gt3_r").unwrap().unwrap();
        let bytes = export(&store, best.id).unwrap();
        assert!(matches!(import(&mut store, &bytes, "spa", None), Err(AcclapError::WrongTrack { .. })));
        let other_car = import(&mut store, &bytes, "monza", Some("ferrari_296_gt3")).unwrap();
        assert!(other_car.warning.unwrap().contains("porsche_992_gt3_r"));

        assert!(matches!(decode(b"NOTALAP\0data"), Err(AcclapError::BadMagic)));
        let mut newer = bytes.clone();
        newer[6..8].copy_from_slice(&2u16.to_le_bytes());
        assert!(matches!(decode(&newer), Err(AcclapError::UnsupportedVersion(2))));
        let truncated = &bytes[..bytes.len() / 2];
        assert!(matches!(decode(truncated), Err(AcclapError::Corrupt(_))));
    }

    #[test]
    fn reference_resolution() {
        let store = store();
        let best = store.best_lap("monza", "porsche_992_gt3_r").unwrap().unwrap();
        let any = store.laps(&LapFilter::default()).unwrap()[0].id;
        assert_eq!(
            ReferenceChoice::from_setting(&ReferenceChoice::Lap(7).to_setting()),
            ReferenceChoice::Lap(7)
        );
        assert_eq!(ReferenceChoice::from_setting("garbage"), ReferenceChoice::Best);
        assert_eq!(
            resolve_reference(&store, "monza", "porsche_992_gt3_r", ReferenceChoice::Best).unwrap(),
            Some(best.id)
        );
        assert_eq!(
            resolve_reference(&store, "monza", "porsche_992_gt3_r", ReferenceChoice::Lap(any)).unwrap(),
            Some(any)
        );
        assert_eq!(
            resolve_reference(&store, "monza", "porsche_992_gt3_r", ReferenceChoice::Lap(999_999)).unwrap(),
            Some(best.id),
            "a missing lap falls back to the best"
        );
        assert_eq!(resolve_reference(&store, "spa", "x", ReferenceChoice::Best).unwrap(), None);
    }
}
