//! Lap analysis for the desktop screens.

#![allow(clippy::missing_errors_doc)]

use acc_core::acclap;
use acc_core::analysis::{
    self, LapAnalysis, Resampled, SegmentKind, SegmentMetrics, TheoreticalBest, TyreStats,
};
use acc_core::reports;
use acc_core::store::{LapFilter, SessionSource};
use anyhow::Context as _;

use super::game::{self, TraceDto, TrackEdgesDto};
use super::laps::{LapDto, SessionDto, lap_dto, session_dto};
use super::settings::{load_analysis_settings, reference_choice, window};
use crate::host;

/// Channels of a lap on the analysis grid.
#[derive(Debug, Clone, PartialEq)]
pub struct ChannelsDto {
    /// Lap time, ms.
    pub time_ms: Vec<f32>,
    /// km/h
    pub speed_kmh: Vec<f32>,
    /// 0..1
    pub gas: Vec<f32>,
    /// 0..1
    pub brake: Vec<f32>,
    /// -1..1
    pub steer: Vec<f32>,
    pub gear: Vec<f32>,
    /// psi, FL FR RL RR, flattened (4 × grid)
    pub pressure: Vec<f32>,
    /// °C, FL FR RL RR, flattened (4 × grid)
    pub tyre_temp: Vec<f32>,
}

/// Metrics of one lap in one segment.
#[derive(Debug, Clone, PartialEq)]
pub struct MetricsDto {
    pub time_ms: f32,
    pub entry_speed_kmh: f32,
    pub exit_speed_kmh: f32,
    pub min_speed_kmh: f32,
    pub min_speed_pos: f32,
    pub brake_start_pos: Option<f32>,
    pub brake_peak: f32,
    pub brake_release_pos: Option<f32>,
    pub full_throttle_pos: Option<f32>,
}

/// A corner or a straight, lap against reference.
#[derive(Debug, Clone, PartialEq)]
pub struct SegmentDto {
    pub index: u32,
    pub name: String,
    pub is_corner: bool,
    pub start: f32,
    /// Smaller than `start` across the finish line.
    pub end: f32,
    /// ms, positive = time lost
    pub delta_ms: f32,
    pub lap: MetricsDto,
    pub reference: MetricsDto,
}

/// One tyre over a lap.
#[derive(Debug, Clone, PartialEq)]
pub struct TyreDto {
    pub wheel: String,
    pub pressure_min: f32,
    pub pressure_avg: f32,
    pub pressure_max: f32,
    /// 0..1
    pub in_window: f32,
    pub low: bool,
    pub high: bool,
    pub temp_avg_c: f32,
    pub temp_max_c: f32,
}

/// The track screen's data.
#[derive(Debug, Clone, PartialEq)]
pub struct LapAnalysisDto {
    pub lap: LapDto,
    pub reference: LapDto,
    pub track_name: String,
    /// Corner boundaries not yet derived from recorded laps.
    pub corners_provisional: bool,
    /// Grid positions, 0..1.
    pub pos: Vec<f32>,
    /// lap − reference, ms
    pub delta_ms: Vec<f32>,
    pub lap_channels: ChannelsDto,
    pub reference_channels: ChannelsDto,
    /// Track map from the reference lap, m.
    pub map_x: Vec<f32>,
    pub map_z: Vec<f32>,
    /// Both cars over the lap, for the close-up.
    pub lap_trace: TraceDto,
    pub reference_trace: TraceDto,
    /// From the ACC installation; `None` without it or for another layout.
    pub edges: Option<TrackEdgesDto>,
    pub segments: Vec<SegmentDto>,
    pub tyres: Vec<TyreDto>,
    pub reference_tyres: Vec<TyreDto>,
    pub pressure_low: f32,
    pub pressure_high: f32,
    pub track_length_m: f32,
}

/// A theoretical best.
#[derive(Debug, Clone, PartialEq)]
pub struct TheoreticalDto {
    pub total_ms: f32,
    pub part_names: Vec<String>,
    pub part_ms: Vec<f32>,
    pub part_lap_ids: Vec<i64>,
}

/// The home screen's data for a track + car.
#[derive(Debug, Clone, PartialEq)]
pub struct OverviewDto {
    pub track: String,
    pub car_model: String,
    pub track_name: String,
    pub best_lap: Option<LapDto>,
    /// Map of the best lap, m (empty without one).
    pub map_x: Vec<f32>,
    pub map_z: Vec<f32>,
    pub by_sectors: Option<TheoreticalDto>,
    pub by_segments: Option<TheoreticalDto>,
    pub last_session: Option<SessionDto>,
    pub last_session_laps: Vec<LapDto>,
}

/// Best per day.
#[derive(Debug, Clone, PartialEq)]
pub struct DayDto {
    /// YYYY-MM-DD
    pub day: String,
    pub best_lap_ms: i32,
    pub laps: u32,
    pub best_segment_ms: Vec<f32>,
}

/// Progress of a track + car.
#[derive(Debug, Clone, PartialEq)]
pub struct ProgressDto {
    pub segment_names: Vec<String>,
    pub days: Vec<DayDto>,
}

fn channels(r: &Resampled) -> ChannelsDto {
    ChannelsDto {
        time_ms: r.time_ms.clone(),
        speed_kmh: r.speed_kmh.clone(),
        gas: r.gas.clone(),
        brake: r.brake.clone(),
        steer: r.steer.clone(),
        gear: r.gear.clone(),
        pressure: r.pressure.concat(),
        tyre_temp: r.tyre_temp.concat(),
    }
}

fn metrics(m: &SegmentMetrics) -> MetricsDto {
    MetricsDto {
        time_ms: m.time_ms,
        entry_speed_kmh: m.entry_speed_kmh,
        exit_speed_kmh: m.exit_speed_kmh,
        min_speed_kmh: m.min_speed_kmh,
        min_speed_pos: m.min_speed_pos,
        brake_start_pos: m.brake_start_pos,
        brake_peak: m.brake_peak,
        brake_release_pos: m.brake_release_pos,
        full_throttle_pos: m.full_throttle_pos,
    }
}

fn tyres(t: &[TyreStats]) -> Vec<TyreDto> {
    t.iter()
        .map(|t| TyreDto {
            wheel: t.wheel.to_owned(),
            pressure_min: t.pressure_min,
            pressure_avg: t.pressure_avg,
            pressure_max: t.pressure_max,
            in_window: t.in_window,
            low: t.low,
            high: t.high,
            temp_avg_c: t.temp_avg_c,
            temp_max_c: t.temp_max_c,
        })
        .collect()
}

fn theoretical(t: Option<TheoreticalBest>) -> Option<TheoreticalDto> {
    t.map(|t| TheoreticalDto {
        total_ms: t.total_ms,
        part_names: t.parts.iter().map(|p| p.name.clone()).collect(),
        part_ms: t.parts.iter().map(|p| p.time_ms).collect(),
        part_lap_ids: t.parts.iter().map(|p| p.lap_id).collect(),
    })
}

pub(crate) fn analysis_dto(
    lap: acc_core::store::LapRow,
    reference: acc_core::store::LapRow,
    track: &analysis::TrackConfig,
    a: &LapAnalysis,
    window: analysis::PressureWindow,
) -> LapAnalysisDto {
    LapAnalysisDto {
        lap_trace: game::trace(&a.lap),
        reference_trace: game::trace(&a.reference),
        edges: None,
        lap: lap_dto(lap),
        reference: lap_dto(reference),
        track_name: track.name.clone(),
        corners_provisional: track.provisional,
        pos: a.lap.pos.clone(),
        delta_ms: a.delta_ms.clone(),
        lap_channels: channels(&a.lap),
        reference_channels: channels(&a.reference),
        map_x: a.reference.x.clone(),
        map_z: a.reference.z.clone(),
        segments: a
            .segments
            .iter()
            .map(|s| SegmentDto {
                index: s.segment.index as u32,
                name: s.segment.name.clone(),
                is_corner: s.segment.kind == SegmentKind::Corner,
                start: s.segment.start,
                end: s.segment.end,
                delta_ms: s.delta_ms,
                lap: metrics(&s.lap),
                reference: metrics(&s.reference),
            })
            .collect(),
        tyres: tyres(&a.tyres),
        reference_tyres: tyres(&a.reference_tyres),
        pressure_low: window.low,
        pressure_high: window.high,
        track_length_m: a.track_length_m,
    }
}

/// The reference lap id for a lap: `reference_id`, or the configured choice.
pub(crate) fn reference_for(lap_id: i64, reference_id: Option<i64>) -> anyhow::Result<i64> {
    if let Some(id) = reference_id {
        return Ok(id);
    }
    let choice = reference_choice(load_analysis_settings()?.reference);
    host::host().with_store(|s| {
        let lap = s.lap(lap_id)?.with_context(|| format!("lap {lap_id} not found"))?;
        Ok(acclap::resolve_reference(s, &lap.track, &lap.car_model, choice)?.unwrap_or(lap_id))
    })
}

/// Lap `lap_id` against `reference_id` (or the configured reference).
pub fn analyze_lap(lap_id: i64, reference_id: Option<i64>) -> anyhow::Result<LapAnalysisDto> {
    let reference = reference_for(lap_id, reference_id)?;
    let settings = load_analysis_settings()?;
    let window = window()?;
    let (lap, reference, track, a) = host::host()
        .with_store(|s| reports::analyze_laps(s, lap_id, reference, window, settings.grid_points as usize))?;
    let edges = game::edges_for(&lap.track, &a.lap);
    Ok(LapAnalysisDto { edges, ..analysis_dto(lap, reference, &track, &a, window) })
}

/// Home screen data for `track` + `car_model`.
pub fn overview(track: String, car_model: String) -> anyhow::Result<OverviewDto> {
    let grid = load_analysis_settings()?.grid_points as usize;
    host::host().with_store(|s| {
        let best = s.best_lap(&track, &car_model)?;
        let (map_x, map_z) = match &best {
            Some(b) => match s.lap_samples(b.id)? {
                Some(samples) => {
                    analysis::resample::resample(&samples, 1000).map(|r| (r.x, r.z)).unwrap_or_default()
                }
                None => (Vec::new(), Vec::new()),
            },
            None => (Vec::new(), Vec::new()),
        };
        let t = reports::theoretical(s, &track, &car_model, grid)?;
        // An imported reference is not a session the user drove.
        let last_session = s
            .sessions(200)?
            .into_iter()
            .find(|x| x.track == track && x.car_model == car_model && x.source != SessionSource::Import);
        let last_session_laps = match &last_session {
            Some(sess) => s
                .laps(&LapFilter { session_id: Some(sess.id), ..LapFilter::default() })?
                .into_iter()
                .map(lap_dto)
                .collect(),
            None => Vec::new(),
        };
        Ok(OverviewDto {
            track_name: analysis::track_config(&track).name,
            track,
            car_model,
            best_lap: best.map(lap_dto),
            map_x,
            map_z,
            by_sectors: theoretical(t.by_sectors),
            by_segments: theoretical(t.by_segments),
            last_session: last_session.map(session_dto),
            last_session_laps,
        })
    })
}

/// Progress per day of `track` + `car_model`.
pub fn progress(track: String, car_model: String) -> anyhow::Result<ProgressDto> {
    host::host().with_store(|s| {
        let (segment_names, days) = reports::progress(s, &track, &car_model, 500)?;
        Ok(ProgressDto {
            segment_names,
            days: days
                .into_iter()
                .map(|d| DayDto {
                    day: d.day,
                    best_lap_ms: d.best_lap_ms,
                    laps: d.laps as u32,
                    best_segment_ms: d.best_segment_ms,
                })
                .collect(),
        })
    })
}
