//! Analysis over stored laps: what the desktop screens ask for.

use std::collections::BTreeMap;

use anyhow::Context as _;
use serde::Serialize;

use crate::analysis::{
    self, LapAnalysis, LapInput, PressureWindow, TheoreticalBest, TrackConfig, theoretical::theoretical_best,
};
use crate::store::{LapFilter, LapRow, Store};

/// Analyses stored lap `lap_id` against stored lap `reference_id`.
///
/// # Errors
/// Missing laps or samples, or laps that cannot be resampled.
pub fn analyze_laps(
    store: &Store,
    lap_id: i64,
    reference_id: i64,
    window: PressureWindow,
    grid_points: usize,
) -> anyhow::Result<(LapRow, LapRow, TrackConfig, LapAnalysis)> {
    let lap = store.lap(lap_id)?.with_context(|| format!("lap {lap_id} not found"))?;
    let reference = store.lap(reference_id)?.with_context(|| format!("lap {reference_id} not found"))?;
    let lap_samples = store.lap_samples(lap_id)?.context("lap has no samples")?;
    let ref_samples = store.lap_samples(reference_id)?.context("reference lap has no samples")?;
    let track = analysis::track_config(&lap.track);
    let result = analysis::analyze(
        &LapInput { id: lap.id, lap_time_ms: lap.lap_time_ms, samples: &lap_samples },
        &LapInput { id: reference.id, lap_time_ms: reference.lap_time_ms, samples: &ref_samples },
        &track,
        window,
        grid_points,
    )?;
    Ok((lap, reference, track, result))
}

/// Theoretical best of a track + car, by ACC sectors and by corners/straights.
#[derive(Debug, Clone, PartialEq, Serialize)]
pub struct TheoreticalSummary {
    pub best_lap_ms: Option<i32>,
    pub by_sectors: Option<TheoreticalBest>,
    pub by_segments: Option<TheoreticalBest>,
}

/// Clean laps of a pair (the only ones that count for bests).
fn clean_laps(store: &Store, track: &str, car: &str) -> anyhow::Result<Vec<LapRow>> {
    Ok(store.laps(&LapFilter {
        track: Some(track.to_owned()),
        car_model: Some(car.to_owned()),
        clean_only: true,
        own_only: true,
        ..LapFilter::default()
    })?)
}

/// Segment times of every clean lap of a pair.
fn segment_rows(
    store: &Store,
    laps: &[LapRow],
    track: &TrackConfig,
    grid_points: usize,
) -> anyhow::Result<Vec<(i64, Vec<f32>)>> {
    let mut rows = Vec::with_capacity(laps.len());
    for lap in laps {
        let Some(samples) = store.lap_samples(lap.id)? else { continue };
        if let Ok(times) = analysis::segment_times(
            &LapInput { id: lap.id, lap_time_ms: lap.lap_time_ms, samples: &samples },
            track,
            grid_points,
        ) {
            rows.push((lap.id, times));
        }
    }
    Ok(rows)
}

/// See [`TheoreticalSummary`].
///
/// # Errors
/// Database errors.
pub fn theoretical(
    store: &Store,
    track: &str,
    car: &str,
    grid_points: usize,
) -> anyhow::Result<TheoreticalSummary> {
    let laps = clean_laps(store, track, car)?;
    let sector_count = laps.iter().map(|l| l.sector_ms.len()).max().unwrap_or(0);
    let sector_names: Vec<String> = (1..=sector_count).map(|i| format!("S{i}")).collect();
    let sector_rows: Vec<(i64, Vec<f32>)> =
        laps.iter().map(|l| (l.id, l.sector_ms.iter().map(|&t| t as f32).collect())).collect();
    let config = analysis::track_config(track);
    let segment_names: Vec<String> = config.segments().into_iter().map(|s| s.name).collect();
    Ok(TheoreticalSummary {
        best_lap_ms: store.best_lap(track, car)?.and_then(|l| l.lap_time_ms),
        by_sectors: theoretical_best(&sector_names, &sector_rows),
        by_segments: theoretical_best(&segment_names, &segment_rows(store, &laps, &config, grid_points)?),
    })
}

/// Best lap and best segment times per day.
#[derive(Debug, Clone, PartialEq, Serialize)]
pub struct DayProgress {
    /// `YYYY-MM-DD` (UTC).
    pub day: String,
    pub best_lap_ms: i32,
    pub laps: usize,
    /// Best time per segment that day, in segment order.
    pub best_segment_ms: Vec<f32>,
}

/// Progress of a track + car over days.
///
/// # Errors
/// Database errors.
pub fn progress(
    store: &Store,
    track: &str,
    car: &str,
    grid_points: usize,
) -> anyhow::Result<(Vec<String>, Vec<DayProgress>)> {
    let laps = clean_laps(store, track, car)?;
    let config = analysis::track_config(track);
    let names: Vec<String> = config.segments().into_iter().map(|s| s.name).collect();
    let segments: BTreeMap<i64, Vec<f32>> =
        segment_rows(store, &laps, &config, grid_points)?.into_iter().collect();
    let mut days: BTreeMap<String, DayProgress> = BTreeMap::new();
    for lap in &laps {
        let (Some(time), Some(day)) = (lap.lap_time_ms, lap.recorded_at.get(..10)) else { continue };
        let entry = days.entry(day.to_owned()).or_insert_with(|| DayProgress {
            day: day.to_owned(),
            best_lap_ms: i32::MAX,
            laps: 0,
            best_segment_ms: vec![f32::MAX; names.len()],
        });
        entry.best_lap_ms = entry.best_lap_ms.min(time);
        entry.laps += 1;
        if let Some(seg) = segments.get(&lap.id) {
            for (best, &t) in entry.best_segment_ms.iter_mut().zip(seg) {
                *best = best.min(t);
            }
        }
    }
    Ok((names, days.into_values().collect()))
}

#[cfg(test)]
pub(crate) mod tests_support {
    use crate::recorder::{Recorder, RecorderEvent};
    use crate::session_log::{self, LogEntry};
    use crate::store::{SessionSource, Store};

    /// A store with the laps of `fixtures/sessions/mock_session.acclog`.
    pub(crate) fn store_with_mock_session() -> Store {
        let path = std::path::PathBuf::from(env!("CARGO_MANIFEST_DIR"))
            .join("../../fixtures/sessions/mock_session.acclog");
        let mut store = Store::in_memory().unwrap();
        let mut recorder = Recorder::new(10);
        let mut session = 0;
        for e in session_log::read(&path).unwrap() {
            match e {
                LogEntry::Static(s) => recorder.on_static(&s),
                LogEntry::Sample(p, g) => {
                    for ev in recorder.push(&p, &g) {
                        match ev {
                            RecorderEvent::SessionStarted(m) => {
                                session = store.insert_session(&m, SessionSource::Mock).unwrap();
                            }
                            RecorderEvent::LapCompleted(l) => {
                                store.insert_lap(session, &l).unwrap();
                            }
                        }
                    }
                }
            }
        }
        store
    }
}

#[cfg(test)]
mod tests {
    use super::tests_support::store_with_mock_session;
    use super::*;

    #[test]
    fn reports_over_the_mock_session() {
        let store = store_with_mock_session();
        let best = store.best_lap("monza", "porsche_992_gt3_r").unwrap().unwrap();
        let other = store
            .laps(&LapFilter { clean_only: true, ..LapFilter::default() })
            .unwrap()
            .into_iter()
            .find(|l| l.id != best.id)
            .unwrap();

        let (lap, reference, track, a) =
            analyze_laps(&store, other.id, best.id, PressureWindow::default(), 2000).unwrap();
        assert_eq!((lap.id, reference.id, track.track.as_str()), (other.id, best.id, "monza"));
        let expected = (other.lap_time_ms.unwrap() - best.lap_time_ms.unwrap()) as f32;
        assert!((a.delta_ms[2000] - expected).abs() < 5.0, "{} vs {expected}", a.delta_ms[2000]);
        let segment_total: f32 = a.segments.iter().map(|s| s.delta_ms).sum();
        assert!((segment_total - expected).abs() < 50.0, "{segment_total} vs {expected}");
        assert_eq!(a.tyres.len(), 4);

        let t = theoretical(&store, "monza", "porsche_992_gt3_r", 2000).unwrap();
        let best_ms = best.lap_time_ms.unwrap() as f32;
        let by_sectors = t.by_sectors.unwrap();
        let by_segments = t.by_segments.unwrap();
        assert_eq!(t.best_lap_ms, best.lap_time_ms);
        assert!(by_sectors.total_ms <= best_ms + 1.0, "{} > {best_ms}", by_sectors.total_ms);
        assert!(by_segments.total_ms <= best_ms + 5.0, "{} > {best_ms}", by_segments.total_ms);
        assert_eq!(by_sectors.parts.len(), 3);
        assert_eq!(by_segments.parts.len(), 14);

        let (names, days) = progress(&store, "monza", "porsche_992_gt3_r", 500).unwrap();
        assert_eq!(names.len(), 14);
        assert_eq!(days.len(), 1);
        assert_eq!(days[0].laps, 3);
        assert_eq!(days[0].best_lap_ms, best.lap_time_ms.unwrap());
    }
}
