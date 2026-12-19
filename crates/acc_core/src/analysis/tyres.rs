//! Tyre pressures and temperatures over a lap against the working window.

use serde::{Deserialize, Serialize};

use super::resample::Resampled;

/// Hot pressure window, psi.
#[derive(Debug, Clone, Copy, PartialEq, Serialize, Deserialize)]
pub struct PressureWindow {
    pub low: f32,
    pub high: f32,
}

impl Default for PressureWindow {
    fn default() -> Self {
        Self { low: 26.0, high: 27.5 }
    }
}

/// One tyre over a lap.
#[derive(Debug, Clone, PartialEq, Serialize)]
pub struct TyreStats {
    /// FL, FR, RL or RR.
    pub wheel: &'static str,
    pub pressure_min: f32,
    pub pressure_avg: f32,
    pub pressure_max: f32,
    /// Share of the lap with the pressure inside the window, 0..1.
    pub in_window: f32,
    /// Average pressure below / above the window.
    pub low: bool,
    pub high: bool,
    pub temp_avg_c: f32,
    pub temp_max_c: f32,
}

const WHEELS: [&str; 4] = ["FL", "FR", "RL", "RR"];

/// Per-tyre statistics of a lap.
#[must_use]
pub fn tyre_stats(r: &Resampled, window: PressureWindow) -> Vec<TyreStats> {
    (0..4)
        .map(|w| {
            let p = &r.pressure[w];
            let t = &r.tyre_temp[w];
            let len = p.len().max(1) as f32;
            let avg = p.iter().sum::<f32>() / len;
            TyreStats {
                wheel: WHEELS[w],
                pressure_min: p.iter().copied().fold(f32::MAX, f32::min),
                pressure_avg: avg,
                pressure_max: p.iter().copied().fold(f32::MIN, f32::max),
                in_window: p.iter().filter(|&&v| (window.low..=window.high).contains(&v)).count() as f32
                    / len,
                low: avg < window.low,
                high: avg > window.high,
                temp_avg_c: t.iter().sum::<f32>() / len,
                temp_max_c: t.iter().copied().fold(f32::MIN, f32::max),
            }
        })
        .collect()
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::analysis::resample::{resample, tests::synthetic_lap};

    #[test]
    fn window_share_and_flags() {
        let mut r = resample(&synthetic_lap(0.0, |_| 180.0, 5000.0), 100).unwrap();
        // FL: rising 25.0 -> 28.0 linearly: in [26, 27.5] for half the lap.
        let n = r.pos.len();
        r.pressure[0] = (0..n).map(|i| 25.0 + 3.0 * i as f32 / (n - 1) as f32).collect();
        r.pressure[1] = vec![25.0; n];
        r.pressure[2] = vec![28.5; n];
        let s = tyre_stats(&r, PressureWindow::default());
        assert!((s[0].in_window - 0.5).abs() < 0.03, "{}", s[0].in_window);
        assert!(!s[0].low && !s[0].high);
        assert!(s[1].low && s[1].in_window == 0.0);
        assert!(s[2].high);
        assert!(!s[3].low && !s[3].high && (s[3].in_window - 1.0).abs() < 1e-6);
        assert_eq!(s.iter().map(|t| t.wheel).collect::<Vec<_>>(), WHEELS);
    }
}
