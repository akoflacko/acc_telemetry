//! Deterministic lap analysis (no AI): resampling on a position grid, delta
//! to a reference lap, track map, corners and straights with metrics,
//! theoretical best and tyres.

pub mod detect;
pub mod metrics;
pub mod resample;
pub mod theoretical;
pub mod tracks;
pub mod tyres;

use serde::Serialize;

pub use metrics::SegmentMetrics;
pub use resample::{AnalysisError, DEFAULT_GRID_POINTS, Resampled};
pub use theoretical::{BestPart, TheoreticalBest};
pub use tracks::{Segment, SegmentKind, TrackConfig};
pub use tyres::{PressureWindow, TyreStats};

use crate::pb::lap::LapSamples;

/// A lap to analyse.
#[derive(Debug, Clone)]
pub struct LapInput<'a> {
    pub id: i64,
    /// Official lap time, ms (`iLastTime`); the resampled time is scaled to it.
    pub lap_time_ms: Option<i32>,
    pub samples: &'a LapSamples,
}

/// One segment of the lap against the reference.
#[derive(Debug, Clone, PartialEq, Serialize)]
pub struct SegmentComparison {
    pub segment: Segment,
    pub lap: SegmentMetrics,
    pub reference: SegmentMetrics,
    /// lap − reference, ms (positive = time lost).
    pub delta_ms: f32,
}

/// Everything the track screen shows for one lap against a reference.
#[derive(Debug, Clone, PartialEq)]
pub struct LapAnalysis {
    pub lap: Resampled,
    pub reference: Resampled,
    /// lap − reference per grid point, ms.
    pub delta_ms: Vec<f32>,
    pub segments: Vec<SegmentComparison>,
    pub tyres: Vec<TyreStats>,
    pub reference_tyres: Vec<TyreStats>,
    /// From the reference lap, m.
    pub track_length_m: f32,
}

/// Resamples a lap; when the official lap time is known, the grid times are
/// scaled so the lap ends exactly on it (sample timing is ±1 tick).
///
/// # Errors
/// See [`AnalysisError`].
pub fn prepare(input: &LapInput<'_>, n: usize) -> Result<Resampled, AnalysisError> {
    let mut r = resample::resample(input.samples, n)?;
    if let Some(official) = input.lap_time_ms {
        let measured = r.time_ms[r.n()] - r.time_ms[0];
        if measured > 0.0 && (measured - official as f32).abs() < 0.02 * official as f32 {
            let (t0, k) = (r.time_ms[0], official as f32 / measured);
            for t in &mut r.time_ms {
                *t = (*t - t0) * k;
            }
        }
    }
    Ok(r)
}

/// Analyses `lap` against `reference` on `n` grid points.
///
/// # Errors
/// See [`AnalysisError`].
pub fn analyze(
    lap: &LapInput<'_>,
    reference: &LapInput<'_>,
    track: &TrackConfig,
    window: PressureWindow,
    n: usize,
) -> Result<LapAnalysis, AnalysisError> {
    let l = prepare(lap, n)?;
    let r = prepare(reference, n)?;
    let segments = track
        .segments()
        .into_iter()
        .map(|segment| {
            let lm = metrics::segment_metrics(&l, &segment);
            let rm = metrics::segment_metrics(&r, &segment);
            SegmentComparison { delta_ms: lm.time_ms - rm.time_ms, segment, lap: lm, reference: rm }
        })
        .collect();
    Ok(LapAnalysis {
        delta_ms: resample::delta(&l, &r),
        tyres: tyres::tyre_stats(&l, window),
        reference_tyres: tyres::tyre_stats(&r, window),
        track_length_m: resample::path_length(&r),
        segments,
        lap: l,
        reference: r,
    })
}

/// Segment times of one lap (for the theoretical best by segments).
///
/// # Errors
/// See [`AnalysisError`].
pub fn segment_times(lap: &LapInput<'_>, track: &TrackConfig, n: usize) -> Result<Vec<f32>, AnalysisError> {
    let r = prepare(lap, n)?;
    Ok(track.segments().iter().map(|s| metrics::segment_metrics(&r, s).time_ms).collect())
}

/// A track config for `track`: the embedded one, or a single whole-lap segment.
#[must_use]
pub fn track_config(track: &str) -> TrackConfig {
    TrackConfig::embedded(track).unwrap_or_else(|| TrackConfig {
        track: track.to_owned(),
        name: track.to_owned(),
        provisional: true,
        source: "no corner config for this track yet".into(),
        corners: Vec::new(),
    })
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::analysis::resample::tests::synthetic_lap;

    #[test]
    fn segment_deltas_add_up_to_the_lap_delta() {
        let length = 5793.0;
        let fast = synthetic_lap(0.0, |_| 200.0, length);
        let slow = synthetic_lap(0.0, |p| if (0.33..0.39).contains(&p) { 170.0 } else { 200.0 }, length);
        let monza = track_config("monza");
        let a = analyze(
            &LapInput { id: 2, lap_time_ms: None, samples: &slow },
            &LapInput { id: 1, lap_time_ms: None, samples: &fast },
            &monza,
            PressureWindow::default(),
            2000,
        )
        .unwrap();
        let total: f32 = a.segments.iter().map(|s| s.delta_ms).sum();
        let lap_delta = a.delta_ms[2000];
        assert!((total - lap_delta).abs() < 30.0, "{total} vs {lap_delta}");
        // The loss is in Variante della Roggia (0.330..0.385) and the straight after it.
        let worst = a.segments.iter().max_by(|x, y| x.delta_ms.total_cmp(&y.delta_ms)).unwrap();
        assert_eq!(
            worst.segment.name,
            "Variante della Roggia",
            "{:?}",
            a.segments.iter().map(|s| (&s.segment.name, s.delta_ms)).collect::<Vec<_>>()
        );
        assert!((a.track_length_m - length).abs() < 10.0);
    }

    #[test]
    fn official_lap_time_scales_the_grid() {
        let s = synthetic_lap(0.0, |_| 180.0, 5000.0);
        let r = prepare(&LapInput { id: 1, lap_time_ms: Some(100_500), samples: &s }, 2000).unwrap();
        assert!((r.time_ms[2000] - 100_500.0).abs() < 1.0);
    }
}
