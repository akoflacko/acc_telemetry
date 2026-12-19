//! Finding corners in recorded laps, to build `tracks/<track>.json` from data
//! instead of guessing: a corner is a speed minimum preceded by braking (or a
//! lift) and followed by the return to full throttle.

use serde::Serialize;

use super::metrics::{BRAKE_ON, FULL_THROTTLE};
use super::resample::Resampled;

/// A speed drop must be at least this deep to be a corner, km/h.
pub const MIN_SPEED_DROP_KMH: f32 = 15.0;
/// Minima closer than this (fraction of a lap) form one corner (chicanes).
pub const MERGE_DISTANCE: f32 = 0.03;
/// How far before the minimum a corner may start (fraction of a lap).
pub const MAX_APPROACH: f32 = 0.06;
/// A corner ends this far after the return to full throttle (fraction of a
/// lap, ~60 m at Monza) so that its exit speed reflects the exit.
pub const EXIT_MARGIN: f32 = 0.01;

/// A merged corner starts this far before the earliest braking seen (fraction
/// of a lap, ~30 m at Monza): other laps may brake earlier.
pub const ENTRY_MARGIN: f32 = 0.005;

/// A corner found in a lap.
#[derive(Debug, Clone, PartialEq, Serialize)]
pub struct DetectedCorner {
    pub start: f32,
    pub apex: f32,
    pub end: f32,
    pub min_speed_kmh: f32,
}

fn smooth(v: &[f32], half: usize) -> Vec<f32> {
    (0..v.len())
        .map(|i| {
            let (a, b) = (i.saturating_sub(half), (i + half + 1).min(v.len()));
            v[a..b].iter().sum::<f32>() / (b - a) as f32
        })
        .collect()
}

/// Corners of one lap, in lap order.
#[must_use]
pub fn detect_corners(r: &Resampled) -> Vec<DetectedCorner> {
    let n = r.n();
    let speed = smooth(&r.speed_kmh, (n / 1000).max(2));
    let window = (MAX_APPROACH * n as f32) as usize;
    // Local minima deep enough relative to the maxima around them.
    let mut minima: Vec<usize> = Vec::new();
    for i in 1..n {
        if speed[i] > speed[i - 1] || speed[i] > speed[i + 1] {
            continue;
        }
        let before = speed[i.saturating_sub(window)..i].iter().copied().fold(0.0, f32::max);
        let after = speed[i + 1..(i + window).min(n + 1)].iter().copied().fold(0.0, f32::max);
        if before - speed[i] >= MIN_SPEED_DROP_KMH && after - speed[i] >= MIN_SPEED_DROP_KMH {
            match minima.last() {
                Some(&last) if (i - last) as f32 / (n as f32) < MERGE_DISTANCE => {
                    if speed[i] < speed[last]
                        && let Some(slot) = minima.last_mut()
                    {
                        *slot = i;
                    }
                }
                _ => minima.push(i),
            }
        }
    }
    let mut corners: Vec<DetectedCorner> = minima
        .iter()
        .map(|&apex| {
            // Start: the earliest braking (or the speed peak) before the apex.
            let lo = apex.saturating_sub(window);
            let peak = (lo..apex).max_by(|&a, &b| speed[a].total_cmp(&speed[b])).unwrap_or(lo);
            let brake = (peak..apex).find(|&i| r.brake[i] >= BRAKE_ON).unwrap_or(peak);
            // End: back on full throttle after the apex.
            let hi = (apex + window).min(n);
            let throttle = (apex..=hi).find(|&i| r.gas[i] >= FULL_THROTTLE).unwrap_or(hi);
            let end = (throttle + (EXIT_MARGIN * n as f32) as usize).min(n);
            DetectedCorner {
                start: r.pos[brake.min(peak.max(brake))],
                apex: r.pos[apex],
                end: r.pos[end],
                min_speed_kmh: r.speed_kmh[apex],
            }
        })
        .collect();
    // Chicanes: overlapping corners become one.
    corners.dedup_by(|b, a| {
        if b.start <= a.end {
            a.end = a.end.max(b.end);
            if b.min_speed_kmh < a.min_speed_kmh {
                a.apex = b.apex;
                a.min_speed_kmh = b.min_speed_kmh;
            }
            true
        } else {
            false
        }
    });
    corners
}

/// Averages the corners of several laps (matched by apex position) into one
/// set of boundaries: the earliest start (less [`ENTRY_MARGIN`]) and the latest end seen, so the
/// segment contains the braking and the exit on every lap.
#[must_use]
pub fn merge_laps(laps: &[Vec<DetectedCorner>]) -> Vec<DetectedCorner> {
    let Some(first) = laps.iter().max_by_key(|l| l.len()) else { return Vec::new() };
    let mut merged: Vec<DetectedCorner> = first
        .iter()
        .map(|c| {
            let same: Vec<&DetectedCorner> = laps
                .iter()
                .filter_map(|l| l.iter().find(|o| (o.apex - c.apex).abs() < MERGE_DISTANCE))
                .collect();
            DetectedCorner {
                start: same.iter().map(|o| o.start).fold(f32::MAX, f32::min) - ENTRY_MARGIN,
                apex: same.iter().map(|o| o.apex).sum::<f32>() / same.len() as f32,
                end: same.iter().map(|o| o.end).fold(0.0, f32::max),
                min_speed_kmh: same.iter().map(|o| o.min_speed_kmh).sum::<f32>() / same.len() as f32,
            }
        })
        .collect();
    // The margin must not reach into the corner before, or across the line.
    let mut previous_end = 0.0;
    for c in &mut merged {
        c.start = c.start.max(previous_end);
        previous_end = c.end;
    }
    merged
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::analysis::resample::resample;
    use crate::recorder::{Recorder, RecorderEvent};
    use crate::session_log::{self, LogEntry};

    /// The mock's corners are at known positions; the detector must find them.
    #[test]
    fn finds_the_mock_corners() {
        let path = std::path::PathBuf::from(env!("CARGO_MANIFEST_DIR"))
            .join("../../fixtures/sessions/mock_session.acclog");
        let mut recorder = Recorder::new(10);
        let mut laps = Vec::new();
        for e in session_log::read(&path).unwrap() {
            match e {
                LogEntry::Static(s) => recorder.on_static(&s),
                LogEntry::Sample(p, g) => {
                    for ev in recorder.push(&p, &g) {
                        if let RecorderEvent::LapCompleted(l) = ev
                            && l.flags.is_clean()
                        {
                            laps.push(detect_corners(&resample(&l.samples, 2000).unwrap()));
                        }
                    }
                }
            }
        }
        let merged = merge_laps(&laps);
        // Mock corners (apex, min speed): 0.085, 0.22 (fast), 0.335, 0.445, 0.505, 0.68, 0.875.
        let apexes: Vec<f32> = merged.iter().map(|c| c.apex).collect();
        for expected in [0.085, 0.335, 0.445, 0.505, 0.68, 0.875] {
            assert!(apexes.iter().any(|a| (a - expected).abs() < 0.01), "{expected} not in {apexes:?}");
        }
        for c in &merged {
            assert!(c.start < c.apex && c.apex < c.end, "{c:?}");
        }
    }
}
