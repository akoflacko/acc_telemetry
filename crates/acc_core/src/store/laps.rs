//! Sessions and laps.

use std::fmt::Write as _;

use prost::Message as _;
use rusqlite::{OptionalExtension as _, params};

use super::{Store, StoreError};
use crate::pb::{self, lap};
use crate::recorder::{LapFlags, RecordedLap, SessionMeta};

/// Version of the `lap_samples.data` blob: zstd(protobuf `LapSamples`).
pub const SAMPLES_FORMAT: i32 = 1;
const ZSTD_LEVEL: i32 = 9;

/// Where a session came from.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum SessionSource {
    Live,
    Mock,
    Import,
}

impl SessionSource {
    #[must_use]
    pub fn as_str(self) -> &'static str {
        match self {
            Self::Live => "live",
            Self::Mock => "mock",
            Self::Import => "import",
        }
    }

    #[must_use]
    pub fn parse(s: &str) -> Self {
        match s {
            "mock" => Self::Mock,
            "import" => Self::Import,
            _ => Self::Live,
        }
    }
}

/// A stored session.
#[derive(Debug, Clone, PartialEq)]
pub struct SessionRow {
    pub id: i64,
    pub started_at: String,
    pub track: String,
    pub car_model: String,
    pub session_type: pb::SessionType,
    pub session_index: i32,
    pub source: SessionSource,
}

/// A stored lap without its samples.
#[derive(Debug, Clone, PartialEq)]
pub struct LapRow {
    pub id: i64,
    pub session_id: i64,
    pub track: String,
    pub car_model: String,
    pub lap_number: i32,
    pub lap_time_ms: Option<i32>,
    pub sector_ms: Vec<i32>,
    pub flags: LapFlags,
    pub conditions: lap::LapConditions,
    pub setup_name: Option<String>,
    pub note: Option<String>,
    pub sample_rate_hz: u32,
    pub sample_count: u32,
    pub track_length_m: f32,
    pub recorded_at: String,
    pub is_best: bool,
    /// Where the lap's session came from (imported laps are references only).
    pub source: SessionSource,
}

/// Lap list filter.
#[derive(Debug, Clone, Default)]
pub struct LapFilter {
    pub track: Option<String>,
    pub car_model: Option<String>,
    pub session_id: Option<i64>,
    /// Only clean laps (valid, complete, no out/in/pit).
    pub clean_only: bool,
    /// Leave out imported laps (they never count as own laps).
    pub own_only: bool,
    pub limit: Option<u32>,
}

/// Current UTC time, ISO-8601 with milliseconds.
#[must_use]
pub fn now_utc() -> String {
    let now = std::time::SystemTime::now().duration_since(std::time::UNIX_EPOCH).unwrap_or_default();
    format_utc(now.as_millis() as i64)
}

/// Unix ms -> `YYYY-MM-DDTHH:MM:SS.mmmZ` (proleptic Gregorian, UTC).
#[must_use]
pub fn format_utc(unix_ms: i64) -> String {
    let days = unix_ms.div_euclid(86_400_000);
    let ms_of_day = unix_ms.rem_euclid(86_400_000);
    // Civil from days (Howard Hinnant).
    let z = days + 719_468;
    let era = z.div_euclid(146_097);
    let doe = z - era * 146_097;
    let yoe = (doe - doe / 1460 + doe / 36_524 - doe / 146_096) / 365;
    let doy = doe - (365 * yoe + yoe / 4 - yoe / 100);
    let mp = (5 * doy + 2) / 153;
    let d = doy - (153 * mp + 2) / 5 + 1;
    let m = if mp < 10 { mp + 3 } else { mp - 9 };
    let y = yoe + era * 400 + i64::from(m <= 2);
    format!(
        "{y:04}-{m:02}-{d:02}T{:02}:{:02}:{:02}.{:03}Z",
        ms_of_day / 3_600_000,
        ms_of_day / 60_000 % 60,
        ms_of_day / 1000 % 60,
        ms_of_day % 1000
    )
}

/// zstd(protobuf) blob of lap samples.
///
/// # Panics
/// Never: zstd on an in-memory buffer cannot fail for valid input.
#[must_use]
pub fn encode_samples(samples: &lap::LapSamples) -> Vec<u8> {
    zstd::encode_all(samples.encode_to_vec().as_slice(), ZSTD_LEVEL).expect("in-memory zstd")
}

/// Inverse of [`encode_samples`].
///
/// # Errors
/// Corrupt blob.
pub fn decode_samples(blob: &[u8]) -> anyhow::Result<lap::LapSamples> {
    Ok(lap::LapSamples::decode(zstd::decode_all(blob)?.as_slice())?)
}

fn flags_from(r: &rusqlite::Row<'_>, offset: usize) -> rusqlite::Result<LapFlags> {
    Ok(LapFlags {
        valid: r.get(offset)?,
        complete: r.get(offset + 1)?,
        out_lap: r.get(offset + 2)?,
        in_lap: r.get(offset + 3)?,
        pit: r.get(offset + 4)?,
    })
}

const LAP_COLUMNS: &str = "l.id, l.session_id, l.track, l.car_model, l.lap_number, l.lap_time_ms,
    l.is_valid, l.is_complete, l.is_out_lap, l.is_in_lap, l.has_pit,
    l.air_temp, l.road_temp, l.track_grip, l.rain_intensity, l.clock_s, l.session_time_left_ms,
    l.setup_name, l.note, l.sample_rate_hz, l.sample_count, l.track_length_m, l.recorded_at,
    (SELECT s.session_type FROM sessions s WHERE s.id = l.session_id),
    EXISTS (SELECT 1 FROM best_laps b WHERE b.lap_id = l.id),
    (SELECT s.source FROM sessions s WHERE s.id = l.session_id)";

fn lap_row(r: &rusqlite::Row<'_>) -> rusqlite::Result<LapRow> {
    Ok(LapRow {
        id: r.get(0)?,
        session_id: r.get(1)?,
        track: r.get(2)?,
        car_model: r.get(3)?,
        lap_number: r.get(4)?,
        lap_time_ms: r.get(5)?,
        sector_ms: Vec::new(),
        flags: flags_from(r, 6)?,
        conditions: lap::LapConditions {
            air_temp: r.get::<_, Option<f32>>(11)?.unwrap_or_default(),
            road_temp: r.get::<_, Option<f32>>(12)?.unwrap_or_default(),
            track_grip: r.get::<_, Option<i32>>(13)?.unwrap_or_default(),
            rain_intensity: r.get::<_, Option<i32>>(14)?.unwrap_or_default(),
            clock_s: r.get::<_, Option<f32>>(15)?.unwrap_or_default(),
            session_time_left_ms: r.get::<_, Option<i32>>(16)?.unwrap_or_default(),
            session: r.get::<_, Option<i32>>(23)?.unwrap_or_default(),
        },
        setup_name: r.get(17)?,
        note: r.get(18)?,
        sample_rate_hz: r.get(19)?,
        sample_count: r.get(20)?,
        track_length_m: r.get::<_, Option<f32>>(21)?.unwrap_or_default(),
        recorded_at: r.get(22)?,
        is_best: r.get(24)?,
        source: SessionSource::parse(&r.get::<_, String>(25)?),
    })
}

impl Store {
    /// Creates a session.
    ///
    /// # Errors
    /// SQL errors.
    pub fn insert_session(&self, meta: &SessionMeta, source: SessionSource) -> Result<i64, StoreError> {
        self.conn.execute(
            "INSERT INTO sessions (started_at, track, car_model, session_type, session_index, source)
             VALUES (?1, ?2, ?3, ?4, ?5, ?6)",
            params![
                now_utc(),
                meta.track,
                meta.car_model,
                meta.session_type as i32,
                meta.session_index,
                source.as_str()
            ],
        )?;
        Ok(self.conn.last_insert_rowid())
    }

    /// Stores a lap with its samples; updates the best lap of its track + car.
    /// Returns the lap id.
    ///
    /// # Errors
    /// SQL errors.
    pub fn insert_lap(&mut self, session_id: i64, lap: &RecordedLap) -> Result<i64, StoreError> {
        let (track, car, source): (String, String, String) = self.conn.query_row(
            "SELECT track, car_model, source FROM sessions WHERE id = ?1",
            [session_id],
            |r| Ok((r.get(0)?, r.get(1)?, r.get(2)?)),
        )?;
        let own = SessionSource::parse(&source) != SessionSource::Import;
        let tx = self.conn.transaction()?;
        let c = &lap.conditions;
        tx.execute(
            "INSERT INTO laps (session_id, track, car_model, lap_number, lap_time_ms,
                is_valid, is_complete, is_out_lap, is_in_lap, has_pit,
                air_temp, road_temp, track_grip, rain_intensity, clock_s, session_time_left_ms,
                sample_rate_hz, sample_count, track_length_m, recorded_at)
             VALUES (?1, ?2, ?3, ?4, ?5, ?6, ?7, ?8, ?9, ?10, ?11, ?12, ?13, ?14, ?15, ?16, ?17, ?18, ?19, ?20)",
            params![
                session_id,
                track,
                car,
                lap.lap_number,
                lap.lap_time_ms,
                lap.flags.valid,
                lap.flags.complete,
                lap.flags.out_lap,
                lap.flags.in_lap,
                lap.flags.pit,
                c.air_temp,
                c.road_temp,
                c.track_grip,
                c.rain_intensity,
                c.clock_s,
                c.session_time_left_ms,
                lap.samples.sample_rate_hz,
                lap.samples.t_ms.len() as u32,
                lap.track_length_m,
                now_utc(),
            ],
        )?;
        let id = tx.last_insert_rowid();
        for (i, t) in lap.sector_ms.iter().enumerate() {
            tx.execute(
                "INSERT INTO lap_sectors (lap_id, idx, time_ms) VALUES (?1, ?2, ?3)",
                params![id, i as i64, t],
            )?;
        }
        tx.execute(
            "INSERT INTO lap_samples (lap_id, format, data) VALUES (?1, ?2, ?3)",
            params![id, SAMPLES_FORMAT, encode_samples(&lap.samples)],
        )?;
        if let Some(time) = lap.lap_time_ms
            && lap.flags.is_clean()
            && own
        {
            let best: Option<i32> = tx
                .query_row(
                    "SELECT l.lap_time_ms FROM best_laps b JOIN laps l ON l.id = b.lap_id
                     WHERE b.track = ?1 AND b.car_model = ?2",
                    params![track, car],
                    |r| r.get(0),
                )
                .optional()?;
            if best.is_none_or(|b| time < b) {
                tx.execute(
                    "INSERT INTO best_laps (track, car_model, lap_id) VALUES (?1, ?2, ?3)
                     ON CONFLICT (track, car_model) DO UPDATE SET lap_id = excluded.lap_id",
                    params![track, car, id],
                )?;
            }
        }
        tx.commit()?;
        Ok(id)
    }

    /// Sessions, newest first.
    ///
    /// # Errors
    /// SQL errors.
    pub fn sessions(&self, limit: u32) -> Result<Vec<SessionRow>, StoreError> {
        let mut stmt = self.conn.prepare(
            "SELECT id, started_at, track, car_model, session_type, session_index, source
             FROM sessions ORDER BY id DESC LIMIT ?1",
        )?;
        let rows = stmt.query_map([limit], |r| {
            Ok(SessionRow {
                id: r.get(0)?,
                started_at: r.get(1)?,
                track: r.get(2)?,
                car_model: r.get(3)?,
                session_type: pb::SessionType::try_from(r.get::<_, i32>(4)?).unwrap_or_default(),
                session_index: r.get(5)?,
                source: SessionSource::parse(&r.get::<_, String>(6)?),
            })
        })?;
        Ok(rows.collect::<Result<_, _>>()?)
    }

    /// Laps matching `filter`, newest first, with sector times.
    ///
    /// # Errors
    /// SQL errors.
    pub fn laps(&self, filter: &LapFilter) -> Result<Vec<LapRow>, StoreError> {
        let mut sql = format!("SELECT {LAP_COLUMNS} FROM laps l WHERE 1 = 1");
        let mut args: Vec<Box<dyn rusqlite::ToSql>> = Vec::new();
        if let Some(t) = &filter.track {
            args.push(Box::new(t.clone()));
            let _ = write!(sql, " AND l.track = ?{}", args.len());
        }
        if let Some(c) = &filter.car_model {
            args.push(Box::new(c.clone()));
            let _ = write!(sql, " AND l.car_model = ?{}", args.len());
        }
        if let Some(s) = filter.session_id {
            args.push(Box::new(s));
            let _ = write!(sql, " AND l.session_id = ?{}", args.len());
        }
        if filter.own_only {
            sql += " AND (SELECT s.source FROM sessions s WHERE s.id = l.session_id) <> 'import'";
        }
        if filter.clean_only {
            sql += " AND l.is_valid AND l.is_complete AND NOT l.is_out_lap AND NOT l.is_in_lap
                     AND NOT l.has_pit AND l.lap_time_ms IS NOT NULL";
        }
        sql += " ORDER BY l.id DESC";
        if let Some(limit) = filter.limit {
            let _ = write!(sql, " LIMIT {limit}");
        }
        let mut stmt = self.conn.prepare(&sql)?;
        let mut laps: Vec<LapRow> =
            stmt.query_map(rusqlite::params_from_iter(args.iter()), lap_row)?.collect::<Result<_, _>>()?;
        for lap in &mut laps {
            lap.sector_ms = self.sector_times(lap.id)?;
        }
        Ok(laps)
    }

    /// One lap.
    ///
    /// # Errors
    /// SQL errors.
    pub fn lap(&self, id: i64) -> Result<Option<LapRow>, StoreError> {
        let mut lap = self
            .conn
            .query_row(&format!("SELECT {LAP_COLUMNS} FROM laps l WHERE l.id = ?1"), [id], lap_row)
            .optional()?;
        if let Some(lap) = &mut lap {
            lap.sector_ms = self.sector_times(lap.id)?;
        }
        Ok(lap)
    }

    fn sector_times(&self, lap_id: i64) -> Result<Vec<i32>, StoreError> {
        let mut stmt =
            self.conn.prepare_cached("SELECT time_ms FROM lap_sectors WHERE lap_id = ?1 ORDER BY idx")?;
        Ok(stmt.query_map([lap_id], |r| r.get(0))?.collect::<Result<_, _>>()?)
    }

    /// Samples of a lap.
    ///
    /// # Errors
    /// SQL errors or a corrupt blob.
    pub fn lap_samples(&self, lap_id: i64) -> anyhow::Result<Option<lap::LapSamples>> {
        let blob: Option<(i32, Vec<u8>)> = self
            .conn
            .query_row("SELECT format, data FROM lap_samples WHERE lap_id = ?1", [lap_id], |r| {
                Ok((r.get(0)?, r.get(1)?))
            })
            .optional()?;
        match blob {
            None => Ok(None),
            Some((SAMPLES_FORMAT, data)) => Ok(Some(decode_samples(&data)?)),
            Some((format, _)) => anyhow::bail!("unsupported sample format {format}"),
        }
    }

    /// Best clean lap of a track + car.
    ///
    /// # Errors
    /// SQL errors.
    pub fn best_lap(&self, track: &str, car_model: &str) -> Result<Option<LapRow>, StoreError> {
        let id: Option<i64> = self
            .conn
            .query_row(
                "SELECT lap_id FROM best_laps WHERE track = ?1 AND car_model = ?2",
                params![track, car_model],
                |r| r.get(0),
            )
            .optional()?;
        match id {
            Some(id) => self.lap(id),
            None => Ok(None),
        }
    }

    /// Distinct (track, car) pairs that have laps, most recent first.
    ///
    /// # Errors
    /// SQL errors.
    pub fn track_car_pairs(&self) -> Result<Vec<(String, String)>, StoreError> {
        let mut stmt = self
            .conn
            .prepare("SELECT track, car_model FROM laps GROUP BY track, car_model ORDER BY max(id) DESC")?;
        Ok(stmt.query_map([], |r| Ok((r.get(0)?, r.get(1)?)))?.collect::<Result<_, _>>()?)
    }

    /// Sets the user's setup name and note of a lap.
    ///
    /// # Errors
    /// SQL errors.
    pub fn set_lap_notes(
        &self,
        lap_id: i64,
        setup_name: Option<&str>,
        note: Option<&str>,
    ) -> Result<(), StoreError> {
        self.conn.execute(
            "UPDATE laps SET setup_name = ?2, note = ?3 WHERE id = ?1",
            params![lap_id, setup_name.filter(|s| !s.is_empty()), note.filter(|s| !s.is_empty())],
        )?;
        Ok(())
    }

    /// Deletes a lap; recomputes the best lap of its track + car.
    ///
    /// # Errors
    /// SQL errors.
    pub fn delete_lap(&mut self, lap_id: i64) -> Result<(), StoreError> {
        let Some(lap) = self.lap(lap_id)? else { return Ok(()) };
        let tx = self.conn.transaction()?;
        tx.execute("DELETE FROM laps WHERE id = ?1", [lap_id])?;
        tx.execute(
            "INSERT INTO best_laps (track, car_model, lap_id)
             SELECT track, car_model, id FROM laps
             WHERE track = ?1 AND car_model = ?2
               AND (SELECT s.source FROM sessions s WHERE s.id = laps.session_id) <> 'import' AND is_valid AND is_complete AND NOT is_out_lap
               AND NOT is_in_lap AND NOT has_pit AND lap_time_ms IS NOT NULL
             ORDER BY lap_time_ms, id LIMIT 1
             ON CONFLICT (track, car_model) DO UPDATE SET lap_id = excluded.lap_id",
            params![lap.track, lap.car_model],
        )?;
        tx.commit()?;
        Ok(())
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn utc_formatting() {
        assert_eq!(format_utc(0), "1970-01-01T00:00:00.000Z");
        assert_eq!(format_utc(1_797_190_800_123), "2026-12-13T19:40:00.123Z");
        assert_eq!(format_utc(951_782_400_000), "2000-02-29T00:00:00.000Z");
    }
}
