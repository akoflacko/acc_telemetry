//! What is sent to the model: a compact summary of the lap against the
//! reference. Never raw samples: only per-segment metrics, times, tyres and
//! conditions. Distances are in metres from the start line so the model can
//! reason about "braked 12 m earlier".

use serde::Serialize;

use crate::analysis::{LapAnalysis, PressureWindow, SegmentKind};
use crate::pb;
use crate::store::{LapRow, SessionSource};

/// Lap time and conditions of one lap.
#[derive(Debug, Clone, PartialEq, Serialize)]
pub struct LapSummary {
    pub lap_time_s: f32,
    pub sectors_s: Vec<f32>,
    pub valid: bool,
    pub kind: &'static str,
    pub air_temp_c: f32,
    pub track_temp_c: f32,
    pub grip: String,
    pub rain: String,
    pub setup: Option<String>,
}

/// One corner or straight.
#[derive(Debug, Clone, PartialEq, Serialize)]
pub struct SegmentSummary {
    pub name: String,
    pub kind: &'static str,
    pub time_s: f32,
    pub reference_time_s: f32,
    /// Positive = time lost.
    pub delta_s: f32,
    pub entry_kmh: f32,
    pub reference_entry_kmh: f32,
    pub min_kmh: f32,
    pub reference_min_kmh: f32,
    pub exit_kmh: f32,
    pub reference_exit_kmh: f32,
    /// Metres from the start line; `None` when there was no braking.
    pub brake_point_m: Option<f32>,
    pub reference_brake_point_m: Option<f32>,
    pub brake_peak: f32,
    pub reference_brake_peak: f32,
    pub full_throttle_m: Option<f32>,
    pub reference_full_throttle_m: Option<f32>,
}

/// One tyre.
#[derive(Debug, Clone, PartialEq, Serialize)]
pub struct TyreSummary {
    pub wheel: &'static str,
    pub pressure_avg_psi: f32,
    pub pressure_min_psi: f32,
    pub pressure_max_psi: f32,
    pub in_window_pct: f32,
    pub core_temp_avg_c: f32,
}

/// Everything the model gets.
#[derive(Debug, Clone, PartialEq, Serialize)]
pub struct AiSummary {
    pub track: String,
    pub car: String,
    pub track_length_m: f32,
    pub lap: LapSummary,
    pub reference: LapSummary,
    pub delta_total_s: f32,
    pub segments: Vec<SegmentSummary>,
    pub pressure_window_psi: [f32; 2],
    pub tyres: Vec<TyreSummary>,
}

fn round(v: f32, digits: i32) -> f32 {
    let k = 10f32.powi(digits);
    (v * k).round() / k
}

fn lap_summary(row: &LapRow) -> LapSummary {
    let c = &row.conditions;
    LapSummary {
        lap_time_s: round(row.lap_time_ms.unwrap_or_default() as f32 / 1000.0, 3),
        sectors_s: row.sector_ms.iter().map(|&t| round(t as f32 / 1000.0, 3)).collect(),
        valid: row.flags.valid,
        kind: match (row.source, row.is_best) {
            (SessionSource::Import, _) => "imported lap",
            (_, true) => "own best lap",
            _ => "own lap",
        },
        air_temp_c: round(c.air_temp, 1),
        track_temp_c: round(c.road_temp, 1),
        grip: format!("{:?}", pb::TrackGrip::try_from(c.track_grip).unwrap_or_default()),
        rain: format!("{:?}", pb::RainIntensity::try_from(c.rain_intensity).unwrap_or_default()),
        setup: row.setup_name.clone(),
    }
}

/// Builds the summary of `analysis` (lap `lap` against `reference`).
#[must_use]
pub fn build(lap: &LapRow, reference: &LapRow, analysis: &LapAnalysis, window: PressureWindow) -> AiSummary {
    let length = if analysis.track_length_m > 0.0 { analysis.track_length_m } else { lap.track_length_m };
    let m = |p: Option<f32>| p.map(|p| round(p * length, 0));
    AiSummary {
        track: lap.track.clone(),
        car: lap.car_model.clone(),
        track_length_m: round(length, 0),
        lap: lap_summary(lap),
        reference: lap_summary(reference),
        delta_total_s: round(analysis.delta_ms.last().copied().unwrap_or_default() / 1000.0, 3),
        segments: analysis
            .segments
            .iter()
            .map(|s| SegmentSummary {
                name: s.segment.name.clone(),
                kind: match s.segment.kind {
                    SegmentKind::Corner => "corner",
                    SegmentKind::Straight => "straight",
                },
                time_s: round(s.lap.time_ms / 1000.0, 3),
                reference_time_s: round(s.reference.time_ms / 1000.0, 3),
                delta_s: round(s.delta_ms / 1000.0, 3),
                entry_kmh: round(s.lap.entry_speed_kmh, 0),
                reference_entry_kmh: round(s.reference.entry_speed_kmh, 0),
                min_kmh: round(s.lap.min_speed_kmh, 0),
                reference_min_kmh: round(s.reference.min_speed_kmh, 0),
                exit_kmh: round(s.lap.exit_speed_kmh, 0),
                reference_exit_kmh: round(s.reference.exit_speed_kmh, 0),
                brake_point_m: m(s.lap.brake_start_pos),
                reference_brake_point_m: m(s.reference.brake_start_pos),
                brake_peak: round(s.lap.brake_peak, 2),
                reference_brake_peak: round(s.reference.brake_peak, 2),
                full_throttle_m: m(s.lap.full_throttle_pos),
                reference_full_throttle_m: m(s.reference.full_throttle_pos),
            })
            .collect(),
        pressure_window_psi: [window.low, window.high],
        tyres: analysis
            .tyres
            .iter()
            .map(|t| TyreSummary {
                wheel: t.wheel,
                pressure_avg_psi: round(t.pressure_avg, 2),
                pressure_min_psi: round(t.pressure_min, 2),
                pressure_max_psi: round(t.pressure_max, 2),
                in_window_pct: round(t.in_window * 100.0, 0),
                core_temp_avg_c: round(t.temp_avg_c, 1),
            })
            .collect(),
    }
}
