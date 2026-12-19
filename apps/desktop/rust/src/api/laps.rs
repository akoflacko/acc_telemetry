//! Sessions and laps for the desktop UI.

#![allow(clippy::missing_errors_doc)]

use acc_core::acclap;
use acc_core::engine::EngineEvent;
use acc_core::pb;
use acc_core::store::{LapFilter, LapRow, SessionRow, SessionSource};

use crate::frb_generated::StreamSink;
use crate::host;

/// A stored lap (without samples).
#[derive(Debug, Clone, PartialEq)]
pub struct LapDto {
    pub id: i64,
    pub session_id: i64,
    pub track: String,
    pub car_model: String,
    pub lap_number: i32,
    /// ms
    pub lap_time_ms: Option<i32>,
    /// ms per sector
    pub sector_ms: Vec<i32>,
    pub valid: bool,
    pub complete: bool,
    pub out_lap: bool,
    pub in_lap: bool,
    pub pit: bool,
    /// Best own lap of its track + car.
    pub is_best: bool,
    pub imported: bool,
    /// °C
    pub air_temp: f32,
    /// °C
    pub road_temp: f32,
    pub grip: String,
    pub rain: String,
    pub setup_name: Option<String>,
    pub note: Option<String>,
    /// UTC ISO-8601
    pub recorded_at: String,
    /// m
    pub track_length_m: f32,
}

/// A stored session.
#[derive(Debug, Clone, PartialEq)]
pub struct SessionDto {
    pub id: i64,
    /// UTC ISO-8601
    pub started_at: String,
    pub track: String,
    pub car_model: String,
    pub session_type: String,
    /// live, mock or import
    pub source: String,
}

/// A track + car pair with laps.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct TrackCarDto {
    pub track: String,
    pub car_model: String,
}

/// Lap list filter.
#[derive(Debug, Clone, Default)]
pub struct LapFilterDto {
    pub track: Option<String>,
    pub car_model: Option<String>,
    pub session_id: Option<i64>,
    pub clean_only: bool,
    pub own_only: bool,
    pub limit: Option<u32>,
}

/// Recording events (refresh lists when they arrive).
#[derive(Debug, Clone, PartialEq)]
pub enum LapEventDto {
    SessionStarted { session_id: i64, track: String, car_model: String },
    LapSaved { lap_id: i64, lap_number: i32, lap_time_ms: Option<i32>, clean: bool, is_best: bool },
    Error { message: String },
}

/// Outcome of an import.
#[derive(Debug, Clone, PartialEq)]
pub struct ImportResultDto {
    pub lap_id: i64,
    /// A different car, for example.
    pub warning: Option<String>,
}

pub(crate) fn lap_dto(l: LapRow) -> LapDto {
    LapDto {
        id: l.id,
        session_id: l.session_id,
        track: l.track,
        car_model: l.car_model,
        lap_number: l.lap_number,
        lap_time_ms: l.lap_time_ms,
        sector_ms: l.sector_ms,
        valid: l.flags.valid,
        complete: l.flags.complete,
        out_lap: l.flags.out_lap,
        in_lap: l.flags.in_lap,
        pit: l.flags.pit,
        is_best: l.is_best,
        imported: l.source == SessionSource::Import,
        air_temp: l.conditions.air_temp,
        road_temp: l.conditions.road_temp,
        grip: format!("{:?}", pb::TrackGrip::try_from(l.conditions.track_grip).unwrap_or_default()),
        rain: format!("{:?}", pb::RainIntensity::try_from(l.conditions.rain_intensity).unwrap_or_default()),
        setup_name: l.setup_name,
        note: l.note,
        recorded_at: l.recorded_at,
        track_length_m: l.track_length_m,
    }
}

pub(crate) fn session_dto(s: SessionRow) -> SessionDto {
    SessionDto {
        id: s.id,
        started_at: s.started_at,
        track: s.track,
        car_model: s.car_model,
        session_type: format!("{:?}", s.session_type),
        source: s.source.as_str().to_owned(),
    }
}

pub(crate) fn lap_event_dto(e: &EngineEvent) -> LapEventDto {
    match e {
        EngineEvent::SessionStarted { session_id, track, car_model } => LapEventDto::SessionStarted {
            session_id: *session_id,
            track: track.clone(),
            car_model: car_model.clone(),
        },
        EngineEvent::LapSaved { lap_id, lap_number, lap_time_ms, flags, is_best } => LapEventDto::LapSaved {
            lap_id: *lap_id,
            lap_number: *lap_number,
            lap_time_ms: *lap_time_ms,
            clean: flags.is_clean(),
            is_best: *is_best,
        },
        EngineEvent::StoreError(message) => LapEventDto::Error { message: message.clone() },
    }
}

/// Track + car pairs with laps, most recent first.
pub fn track_car_pairs() -> anyhow::Result<Vec<TrackCarDto>> {
    host::host().with_store(|s| {
        Ok(s.track_car_pairs()?
            .into_iter()
            .map(|(track, car_model)| TrackCarDto { track, car_model })
            .collect())
    })
}

/// Sessions, newest first.
pub fn list_sessions(limit: u32) -> anyhow::Result<Vec<SessionDto>> {
    host::host().with_store(|s| Ok(s.sessions(limit)?.into_iter().map(session_dto).collect()))
}

/// Laps, newest first.
pub fn list_laps(filter: LapFilterDto) -> anyhow::Result<Vec<LapDto>> {
    let filter = LapFilter {
        track: filter.track,
        car_model: filter.car_model,
        session_id: filter.session_id,
        clean_only: filter.clean_only,
        own_only: filter.own_only,
        limit: filter.limit,
    };
    host::host().with_store(|s| Ok(s.laps(&filter)?.into_iter().map(lap_dto).collect()))
}

pub fn get_lap(lap_id: i64) -> anyhow::Result<Option<LapDto>> {
    host::host().with_store(|s| Ok(s.lap(lap_id)?.map(lap_dto)))
}

pub fn set_lap_notes(lap_id: i64, setup_name: Option<String>, note: Option<String>) -> anyhow::Result<()> {
    host::host().with_store(|s| Ok(s.set_lap_notes(lap_id, setup_name.as_deref(), note.as_deref())?))
}

pub fn delete_lap(lap_id: i64) -> anyhow::Result<()> {
    host::host().with_store(|s| Ok(s.delete_lap(lap_id)?))
}

/// Writes lap `lap_id` to `path` as `.acclap`.
pub fn export_lap(lap_id: i64, path: String) -> anyhow::Result<()> {
    let bytes = host::host().with_store(|s| Ok(acclap::export(s, lap_id)?))?;
    std::fs::write(&path, bytes)?;
    Ok(())
}

/// Imports the `.acclap` file at `path` as a reference for `track` (+ `car_model`).
pub fn import_lap(path: String, track: String, car_model: Option<String>) -> anyhow::Result<ImportResultDto> {
    let bytes = std::fs::read(&path)?;
    host::host().with_store(|s| {
        let imported = acclap::import(s, &bytes, &track, car_model.as_deref())?;
        Ok(ImportResultDto { lap_id: imported.lap_id, warning: imported.warning })
    })
}

/// Recording events while the engine runs.
pub fn lap_events_stream(sink: StreamSink<LapEventDto>) {
    let mut events = host::host().subscribe_lap_events();
    host::host().spawn(async move {
        loop {
            match events.recv().await {
                Ok(e) => {
                    if sink.add(e).is_err() {
                        break;
                    }
                }
                Err(tokio::sync::broadcast::error::RecvError::Lagged(_)) => {}
                Err(tokio::sync::broadcast::error::RecvError::Closed) => break,
            }
        }
    });
}
