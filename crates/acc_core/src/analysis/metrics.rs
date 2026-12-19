//! Per-segment metrics of a resampled lap. Thresholds are constants so the
//! definitions are explicit and testable.

use serde::Serialize;

use super::resample::Resampled;
use super::tracks::Segment;

/// Brake pressure above which the driver is braking.
pub const BRAKE_ON: f32 = 0.10;
/// Braking must last this long to count as the start of braking.
pub const BRAKE_HOLD_MS: f32 = 100.0;
/// Brake pressure below which the brake counts as released.
pub const BRAKE_OFF: f32 = 0.05;
/// Throttle above which the driver is on full throttle.
pub const FULL_THROTTLE: f32 = 0.95;
/// Full throttle must last this long to count.
pub const THROTTLE_HOLD_MS: f32 = 150.0;

/// Metrics of one lap in one segment. Positions are `normalizedCarPosition`.
#[derive(Debug, Clone, PartialEq, Serialize)]
pub struct SegmentMetrics {
    /// Time spent in the segment, ms.
    pub time_ms: f32,
    /// Speed entering the segment, km/h.
    pub entry_speed_kmh: f32,
    /// Speed leaving the segment, km/h.
    pub exit_speed_kmh: f32,
    /// Lowest speed, km/h, and where.
    pub min_speed_kmh: f32,
    pub min_speed_pos: f32,
    /// First sustained braking (≥ `BRAKE_ON` for `BRAKE_HOLD_MS`).
    pub brake_start_pos: Option<f32>,
    /// Highest brake pressure, 0..1.
    pub brake_peak: f32,
    /// Where the brake drops below `BRAKE_OFF` after the braking started.
    pub brake_release_pos: Option<f32>,
    /// First sustained full throttle after the minimum speed.
    pub full_throttle_pos: Option<f32>,
}

/// Grid indices of a segment, in driving order (wrapping across the line).
#[must_use]
pub fn segment_indices(r: &Resampled, s: &Segment) -> Vec<usize> {
    let n = r.n();
    let (a, b) = (r.index(s.start), r.index(s.end));
    if a <= b { (a..=b).collect() } else { (a..=n).chain(0..=b).collect() }
}

/// Time between two positions in driving order, ms (wrapping across the line).
fn time_between(r: &Resampled, start: f32, end: f32) -> f32 {
    let lap = r.time_ms[r.n()] - r.time_ms[0];
    let d = r.time_at(end) - r.time_at(start);
    if end < start { d + lap } else { d }
}

/// Elapsed time from index `from` to `to` along `idx`.
fn elapsed(r: &Resampled, idx: &[usize], from: usize, to: usize) -> f32 {
    let lap = r.time_ms[r.n()] - r.time_ms[0];
    let d = r.time_ms[idx[to]] - r.time_ms[idx[from]];
    if d < 0.0 { d + lap } else { d }
}

/// First position in `range` where `pred` holds for at least `hold_ms`.
fn sustained(
    r: &Resampled,
    idx: &[usize],
    range: std::ops::Range<usize>,
    hold_ms: f32,
    pred: impl Fn(usize) -> bool,
) -> Option<usize> {
    let mut run_start: Option<usize> = None;
    for k in range {
        if pred(idx[k]) {
            let s = *run_start.get_or_insert(k);
            if elapsed(r, idx, s, k) >= hold_ms {
                return Some(s);
            }
        } else {
            run_start = None;
        }
    }
    None
}

/// Metrics of `r` in `segment`.
#[must_use]
pub fn segment_metrics(r: &Resampled, segment: &Segment) -> SegmentMetrics {
    let idx = segment_indices(r, segment);
    let at = |k: usize| idx[k];
    let (min_k, min_speed) = idx
        .iter()
        .enumerate()
        .map(|(k, &i)| (k, r.speed_kmh[i]))
        .min_by(|a, b| a.1.total_cmp(&b.1))
        .unwrap_or((0, 0.0));
    let brake_start = sustained(r, &idx, 0..idx.len(), BRAKE_HOLD_MS, |i| r.brake[i] >= BRAKE_ON);
    let brake_peak = idx.iter().map(|&i| r.brake[i]).fold(0.0, f32::max);
    let brake_release =
        brake_start.and_then(|s| (s..idx.len()).find(|&k| r.brake[at(k)] < BRAKE_OFF)).map(|k| r.pos[at(k)]);
    let full_throttle = sustained(r, &idx, min_k..idx.len(), THROTTLE_HOLD_MS, |i| r.gas[i] >= FULL_THROTTLE)
        .map(|k| r.pos[at(k)]);
    SegmentMetrics {
        time_ms: time_between(r, segment.start, segment.end),
        entry_speed_kmh: r.speed_kmh[at(0)],
        exit_speed_kmh: r.speed_kmh[at(idx.len() - 1)],
        min_speed_kmh: min_speed,
        min_speed_pos: r.pos[at(min_k)],
        brake_start_pos: brake_start.map(|k| r.pos[at(k)]),
        brake_peak,
        brake_release_pos: brake_release,
        full_throttle_pos: full_throttle,
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::analysis::resample::{resample, tests::synthetic_lap};
    use crate::analysis::tracks::SegmentKind;

    /// A lap with one corner: brake 0.80 from 0.300 to 0.340 (ramped down from
    /// 0.330), minimum speed at 0.350, full throttle from 0.380.
    fn cornering_lap() -> Resampled {
        let speed = |p: f32| {
            if (0.30..0.35).contains(&p) {
                250.0 - (p - 0.30) / 0.05 * 150.0
            } else if (0.35..0.40).contains(&p) {
                100.0 + (p - 0.35) / 0.05 * 150.0
            } else {
                250.0
            }
        };
        let mut s = synthetic_lap(0.0, speed, 5000.0);
        for i in 0..s.pos.len() {
            let p = s.pos[i];
            s.brake[i] = if (0.300..0.330).contains(&p) {
                0.8
            } else if (0.330..0.340).contains(&p) {
                0.8 * (0.340 - p) / 0.010
            } else {
                0.0
            };
            s.gas[i] = if (0.300..0.350).contains(&p) {
                0.0
            } else if (0.350..0.380).contains(&p) {
                0.6
            } else {
                1.0
            };
        }
        resample(&s, 2000).unwrap()
    }

    fn corner() -> Segment {
        Segment { index: 0, name: "T1".into(), kind: SegmentKind::Corner, start: 0.29, end: 0.42 }
    }

    #[test]
    fn corner_metrics_on_known_traces() {
        let m = segment_metrics(&cornering_lap(), &corner());
        let close = |a: Option<f32>, b: f32| a.is_some_and(|a| (a - b).abs() < 0.0015);
        assert!(close(m.brake_start_pos, 0.300), "{m:?}");
        assert!((m.brake_peak - 0.8).abs() < 1e-3);
        // 0.8 * (0.340 - p) / 0.010 < 0.05 at p > 0.339375.
        assert!(close(m.brake_release_pos, 0.3394), "{m:?}");
        assert!((m.min_speed_kmh - 100.0).abs() < 1.0 && (m.min_speed_pos - 0.35).abs() < 0.001, "{m:?}");
        assert!(close(m.full_throttle_pos, 0.380), "{m:?}");
        assert!((m.entry_speed_kmh - 250.0).abs() < 1.0 && (m.exit_speed_kmh - 250.0).abs() < 1.0);
        assert!(m.time_ms > 0.0);
    }

    #[test]
    fn short_brake_stabs_and_throttle_blips_do_not_count() {
        let mut r = cornering_lap();
        // A 20 ms brake stab at 0.295 and a throttle blip at 0.36.
        let stab = r.index(0.295);
        r.brake[stab] = 0.5;
        let blip = r.index(0.36);
        r.gas[blip] = 1.0;
        let m = segment_metrics(&r, &corner());
        assert!(m.brake_start_pos.is_some_and(|p| p >= 0.2995), "{m:?}");
        assert!(m.full_throttle_pos.is_some_and(|p| p >= 0.3795), "{m:?}");
    }

    #[test]
    fn segment_across_the_finish_line() {
        let r = resample(&synthetic_lap(0.0, |_| 180.0, 5000.0), 2000).unwrap();
        let s = Segment { index: 0, name: "S/F".into(), kind: SegmentKind::Straight, start: 0.9, end: 0.1 };
        let m = segment_metrics(&r, &s);
        // 20% of 100 s.
        assert!((m.time_ms - 20_000.0).abs() < 60.0, "{}", m.time_ms);
    }
}
