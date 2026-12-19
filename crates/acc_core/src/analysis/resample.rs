//! Resampling a lap onto an even grid of track position.
//!
//! Samples arrive evenly in *time*; comparing two laps needs them evenly in
//! *distance*. Positions are unwrapped across the finish line (a lap may start
//! at 0.999 and end at 0.001), made monotonic (standing still or a tiny
//! backward step must not break interpolation), then every channel is
//! linearly interpolated at `k / n`, k = 0..n.

use crate::pb::lap::LapSamples;

/// Default number of grid points.
pub const DEFAULT_GRID_POINTS: usize = 2000;

/// Analysis errors.
#[derive(Debug, thiserror::Error, PartialEq)]
pub enum AnalysisError {
    #[error("the lap has too few samples ({0})")]
    TooFewSamples(usize),
    #[error("the lap covers only {0:.0}% of the track")]
    Partial(f32),
    #[error("columns of the lap samples have different lengths")]
    Ragged,
}

/// A lap on an even position grid: `n + 1` points from 0.0 to 1.0.
#[derive(Debug, Clone, PartialEq)]
pub struct Resampled {
    /// Grid positions, `k / n`.
    pub pos: Vec<f32>,
    /// Lap time at each grid position, ms.
    pub time_ms: Vec<f32>,
    pub speed_kmh: Vec<f32>,
    pub gas: Vec<f32>,
    pub brake: Vec<f32>,
    pub steer: Vec<f32>,
    pub gear: Vec<f32>,
    pub rpm: Vec<f32>,
    pub x: Vec<f32>,
    pub z: Vec<f32>,
    /// Direction of the nose, rad (`atan2(dz, dx)`, continuous). For laps
    /// without a recorded heading: the direction of travel.
    pub heading: Vec<f32>,
    /// Whether `heading` was recorded, so slides are visible.
    pub heading_measured: bool,
    /// Axles relative to the car position, m; 0 = not recorded.
    pub front_axle_m: f32,
    pub rear_axle_m: f32,
    pub track_width_m: f32,
    /// FL, FR, RL, RR
    pub pressure: [Vec<f32>; 4],
    /// FL, FR, RL, RR
    pub tyre_temp: [Vec<f32>; 4],
}

impl Resampled {
    /// Number of grid intervals.
    #[must_use]
    pub fn n(&self) -> usize {
        self.pos.len() - 1
    }

    /// Grid index nearest to `pos` (0..=1).
    #[must_use]
    pub fn index(&self, pos: f32) -> usize {
        ((pos.clamp(0.0, 1.0) * self.n() as f32).round() as usize).min(self.n())
    }

    /// Lap time at `pos`, ms (linear between grid points).
    #[must_use]
    pub fn time_at(&self, pos: f32) -> f32 {
        let f = pos.clamp(0.0, 1.0) * self.n() as f32;
        let i = (f.floor() as usize).min(self.n() - 1);
        let t = f - i as f32;
        self.time_ms[i] + (self.time_ms[i + 1] - self.time_ms[i]) * t
    }
}

/// Unwrapped, monotonic positions of `pos`.
fn unwrap_positions(pos: &[f32]) -> Vec<f32> {
    let mut out = Vec::with_capacity(pos.len());
    let mut offset = 0.0f32;
    let mut prev: Option<f32> = None;
    for &p in pos {
        if let Some(q) = prev {
            let d = p - q;
            if d < -0.5 {
                offset += 1.0;
            } else if d > 0.5 {
                offset -= 1.0;
            }
        }
        prev = Some(p);
        out.push(p + offset);
    }
    // A lap that starts just before the line (0.999...) begins at about -0.001.
    if out.first().is_some_and(|&first| first > 0.5) {
        for p in &mut out {
            *p -= 1.0;
        }
    }
    for i in 1..out.len() {
        if out[i] < out[i - 1] {
            out[i] = out[i - 1];
        }
    }
    out
}

/// Interpolates `values` (sampled at monotonic `at`) on the grid.
fn interpolate(at: &[f32], values: &[f32], grid: &[f32]) -> Vec<f32> {
    let mut out = Vec::with_capacity(grid.len());
    let mut j = 0;
    for &g in grid {
        while j + 1 < at.len() && at[j + 1] < g {
            j += 1;
        }
        let v = if g <= at[0] {
            values[0]
        } else if j + 1 >= at.len() {
            values[at.len() - 1]
        } else {
            let span = at[j + 1] - at[j];
            if span <= f32::EPSILON {
                values[j + 1]
            } else {
                let t = ((g - at[j]) / span).clamp(0.0, 1.0);
                values[j] + (values[j + 1] - values[j]) * t
            }
        };
        out.push(v);
    }
    out
}

/// Time interpolation: like [`interpolate`], but extrapolated linearly
/// before the first and after the last sample so that the grid ends exactly
/// at the line.
fn interpolate_time(at: &[f32], t: &[f32], grid: &[f32]) -> Vec<f32> {
    let mut out = interpolate(at, t, grid);
    let rate = |a: usize, b: usize| {
        let dp = at[b] - at[a];
        (dp > 1e-6).then(|| (t[b] - t[a]) / dp)
    };
    let first_moving = (1..at.len()).find(|&i| at[i] > at[0] + 1e-4);
    if let Some(i) = first_moving
        && let Some(r) = rate(0, i)
    {
        for (k, &g) in grid.iter().enumerate() {
            if g < at[0] {
                out[k] = t[0] - (at[0] - g) * r;
            }
        }
    }
    let last = at.len() - 1;
    let last_moving = (0..last).rev().find(|&i| at[i] < at[last] - 1e-4);
    if let Some(i) = last_moving
        && let Some(r) = rate(i, last)
    {
        for (k, &g) in grid.iter().enumerate() {
            if g > at[last] {
                out[k] = t[last] + (g - at[last]) * r;
            }
        }
    }
    out
}

/// Angles without jumps of a full turn.
fn unwrap_angles(angles: impl Iterator<Item = f32>) -> Vec<f32> {
    use std::f32::consts::{PI, TAU};
    let mut previous: Option<f32> = None;
    angles
        .map(|a| {
            let a = previous.map_or(a, |p| p + (a - p + PI).rem_euclid(TAU) - PI);
            previous = Some(a);
            a
        })
        .collect()
}

/// Direction of travel at each point of a path, rad.
fn path_direction(x: &[f32], z: &[f32]) -> Vec<f32> {
    let last = x.len() - 1;
    let mut previous = 0.0;
    unwrap_angles((0..=last).map(|i| {
        let (a, b) = (i.saturating_sub(1), (i + 1).min(last));
        let (dx, dz) = (x[b] - x[a], z[b] - z[a]);
        if dx.hypot(dz) > 1e-3 {
            previous = dz.atan2(dx);
        }
        previous
    }))
}

/// Resamples `s` onto `n` grid intervals.
///
/// # Errors
/// Too few samples, ragged columns, or a lap covering less than 90% of the track.
pub fn resample(s: &LapSamples, n: usize) -> Result<Resampled, AnalysisError> {
    let len = s.t_ms.len();
    if len < 10 || n < 10 {
        return Err(AnalysisError::TooFewSamples(len));
    }
    let columns = [
        s.pos.len(),
        s.speed_kmh.len(),
        s.gas.len(),
        s.brake.len(),
        s.steer.len(),
        s.gear.len(),
        s.rpm.len(),
        s.x.len(),
        s.z.len(),
        s.pressure_fl.len(),
        s.pressure_fr.len(),
        s.pressure_rl.len(),
        s.pressure_rr.len(),
        s.tyre_temp_fl.len(),
        s.tyre_temp_fr.len(),
        s.tyre_temp_rl.len(),
        s.tyre_temp_rr.len(),
    ];
    if columns.iter().any(|&c| c != len) {
        return Err(AnalysisError::Ragged);
    }
    let at = unwrap_positions(&s.pos);
    let covered = at[len - 1] - at[0];
    if covered < 0.9 {
        return Err(AnalysisError::Partial(covered * 100.0));
    }
    let grid: Vec<f32> = (0..=n).map(|k| k as f32 / n as f32).collect();
    let f = |v: &[f32]| interpolate(&at, v, &grid);
    let ints = |v: &[i32]| v.iter().map(|&x| x as f32).collect::<Vec<_>>();
    let time: Vec<f32> = s.t_ms.iter().map(|&t| t as f32).collect();
    let (x, z) = (f(&s.x), f(&s.z));
    let heading_measured = s.heading.len() == len;
    let heading =
        if heading_measured { f(&unwrap_angles(s.heading.iter().copied())) } else { path_direction(&x, &z) };
    Ok(Resampled {
        time_ms: interpolate_time(&at, &time, &grid),
        speed_kmh: f(&s.speed_kmh),
        gas: f(&s.gas),
        brake: f(&s.brake),
        steer: f(&s.steer),
        gear: f(&ints(&s.gear)),
        rpm: f(&ints(&s.rpm)),
        x,
        z,
        heading,
        heading_measured,
        front_axle_m: s.front_axle_m,
        rear_axle_m: s.rear_axle_m,
        track_width_m: s.track_width_m,
        pressure: [f(&s.pressure_fl), f(&s.pressure_fr), f(&s.pressure_rl), f(&s.pressure_rr)],
        tyre_temp: [f(&s.tyre_temp_fl), f(&s.tyre_temp_fr), f(&s.tyre_temp_rl), f(&s.tyre_temp_rr)],
        pos: grid,
    })
}

/// Time difference lap − reference at every grid point, ms (positive = slower).
///
/// # Panics
/// When the grids differ in size.
#[must_use]
pub fn delta(lap: &Resampled, reference: &Resampled) -> Vec<f32> {
    assert_eq!(lap.pos.len(), reference.pos.len(), "laps resampled on different grids");
    lap.time_ms.iter().zip(&reference.time_ms).map(|(a, b)| a - b).collect()
}

/// Length of the X/Z path of a resampled lap, m.
#[must_use]
pub fn path_length(r: &Resampled) -> f32 {
    r.x.windows(2)
        .zip(r.z.windows(2))
        .map(|(x, z)| ((x[1] - x[0]).powi(2) + (z[1] - z[0]).powi(2)).sqrt())
        .sum()
}

#[cfg(test)]
pub(crate) mod tests {
    use super::*;

    /// A synthetic lap: position from `start` (may be just before the line)
    /// to one lap later, at a speed given per position; samples every 10 ms.
    pub(crate) fn synthetic_lap(start: f32, speed_at: impl Fn(f32) -> f32, length_m: f32) -> LapSamples {
        let mut s = LapSamples { sample_rate_hz: 100, ..Default::default() };
        let (mut p, mut t) = (start, 0.0f32);
        let end = start + 1.0 + 0.001;
        while p <= end {
            let wrapped = p.rem_euclid(1.0);
            let v = speed_at(wrapped);
            s.t_ms.push(t as i32);
            s.pos.push(wrapped);
            s.speed_kmh.push(v);
            s.gas.push(1.0);
            s.brake.push(0.0);
            s.steer.push(0.0);
            s.gear.push(4);
            s.rpm.push(7000);
            let angle = wrapped * std::f32::consts::TAU;
            s.x.push(length_m / std::f32::consts::TAU * angle.cos());
            s.z.push(length_m / std::f32::consts::TAU * angle.sin());
            for c in [
                &mut s.pressure_fl,
                &mut s.pressure_fr,
                &mut s.pressure_rl,
                &mut s.pressure_rr,
                &mut s.tyre_temp_fl,
                &mut s.tyre_temp_fr,
                &mut s.tyre_temp_rl,
                &mut s.tyre_temp_rr,
            ] {
                c.push(26.5);
            }
            s.sector.push(0);
            s.y.push(0.0);
            s.acc_lat.push(0.0);
            s.acc_long.push(0.0);
            let dt = 10.0;
            p += v / 3.6 * dt / 1000.0 / length_m;
            t += dt;
        }
        s
    }

    #[test]
    fn constant_speed_gives_linear_time_across_the_finish_line() {
        // 180 km/h = 50 m/s on 5000 m: a 100 s lap, starting just before the line.
        let s = synthetic_lap(0.9995, |_| 180.0, 5000.0);
        let r = resample(&s, 2000).unwrap();
        assert_eq!(r.pos.len(), 2001);
        // The samples start 2.5 m before the line: 50 ms at 50 m/s.
        assert!((r.time_ms[0] - 50.0).abs() < 5.0, "time at the line: {}", r.time_ms[0]);
        assert!((r.time_ms[2000] - r.time_ms[0] - 100_000.0).abs() < 50.0, "{}", r.time_ms[2000]);
        assert!((r.time_at(0.5) - r.time_ms[0] - 50_000.0).abs() < 50.0);
        for w in r.time_ms.windows(2) {
            assert!(w[1] >= w[0], "time is monotonic");
        }
        assert!((path_length(&r) - 5000.0).abs() < 5.0, "{}", path_length(&r));
    }

    #[test]
    fn delta_matches_a_known_slow_section() {
        // Reference 50 m/s everywhere; the lap is 10% slower between 0.4 and 0.6.
        let length = 5000.0;
        let reference = resample(&synthetic_lap(0.0, |_| 180.0, length), 2000).unwrap();
        let lap = resample(
            &synthetic_lap(0.0, |p| if (0.4..0.6).contains(&p) { 162.0 } else { 180.0 }, length),
            2000,
        )
        .unwrap();
        let d = delta(&lap, &reference);
        // 1000 m at 45 m/s instead of 50 m/s: +2.222 s.
        let expected = 1000.0 / 45.0 * 1000.0 - 1000.0 / 50.0 * 1000.0;
        assert!(d[reference.index(0.3)].abs() < 30.0, "before: {}", d[reference.index(0.3)]);
        assert!(
            (d[reference.index(0.5)] - expected / 2.0).abs() < 40.0,
            "middle: {}",
            d[reference.index(0.5)]
        );
        assert!((d[reference.index(0.8)] - expected).abs() < 40.0, "after: {}", d[reference.index(0.8)]);
        assert!((d[2000] - expected).abs() < 40.0, "end: {}", d[2000]);
    }

    #[test]
    fn heading_is_recorded_or_the_direction_of_travel() {
        use std::f32::consts::{FRAC_PI_2, TAU};
        let mut s = synthetic_lap(0.0, |_| 180.0, 5000.0);
        let r = resample(&s, 2000).unwrap();
        assert!(!r.heading_measured);
        // The synthetic lap is a circle: the direction turns by one full turn, without jumps.
        assert!(
            (r.heading[1000] - r.heading[0] - TAU / 2.0).abs() < 0.02,
            "{} {}",
            r.heading[0],
            r.heading[1000]
        );
        // Recorded: nose 0.1 rad into the turn, stored within ±π.
        s.heading = s.pos.iter().map(|p| (p * TAU + FRAC_PI_2 + 0.1 + 3.0).rem_euclid(TAU) - 3.0).collect();
        let m = resample(&s, 2000).unwrap();
        assert!(m.heading_measured);
        for i in [10, 500, 1234, 1900] {
            let slide = (m.heading[i] - r.heading[i] + 3.0).rem_euclid(TAU) - 3.0;
            assert!((slide - 0.1).abs() < 0.01, "{i}: {slide}");
        }
    }

    #[test]
    fn partial_and_short_laps_are_rejected() {
        let mut s = synthetic_lap(0.0, |_| 180.0, 5000.0);
        let half = s.t_ms.len() / 2;
        assert!(resample(&s, 10).is_ok());
        for c in [&mut s.pos, &mut s.speed_kmh] {
            c.truncate(half);
        }
        assert_eq!(resample(&s, 2000), Err(AnalysisError::Ragged));
        let s = synthetic_lap(0.0, |_| 180.0, 5000.0);
        let mut partial = s.clone();
        let keep = s.t_ms.len() / 2;
        partial.t_ms.truncate(keep);
        for c in [
            &mut partial.pos,
            &mut partial.speed_kmh,
            &mut partial.gas,
            &mut partial.brake,
            &mut partial.steer,
            &mut partial.x,
            &mut partial.z,
            &mut partial.pressure_fl,
            &mut partial.pressure_fr,
            &mut partial.pressure_rl,
            &mut partial.pressure_rr,
            &mut partial.tyre_temp_fl,
            &mut partial.tyre_temp_fr,
            &mut partial.tyre_temp_rl,
            &mut partial.tyre_temp_rr,
        ] {
            c.truncate(keep);
        }
        partial.gear.truncate(keep);
        partial.rpm.truncate(keep);
        assert!(matches!(resample(&partial, 2000), Err(AnalysisError::Partial(_))));
    }

    #[test]
    fn standing_still_does_not_break_interpolation() {
        let mut s = synthetic_lap(0.0, |_| 180.0, 5000.0);
        // Insert 2 s standing at position 0.25.
        let i = s.pos.iter().position(|&p| p > 0.25).unwrap();
        let (p, t0) = (s.pos[i], s.t_ms[i]);
        for k in 1..=200 {
            s.pos.insert(i + k, p);
            s.t_ms.insert(i + k, t0 + k as i32 * 10);
            for c in [&mut s.speed_kmh, &mut s.gas, &mut s.brake, &mut s.steer, &mut s.x, &mut s.z] {
                let v = c[i];
                c.insert(i + k, v);
            }
            for c in [
                &mut s.pressure_fl,
                &mut s.pressure_fr,
                &mut s.pressure_rl,
                &mut s.pressure_rr,
                &mut s.tyre_temp_fl,
                &mut s.tyre_temp_fr,
                &mut s.tyre_temp_rl,
                &mut s.tyre_temp_rr,
            ] {
                c.insert(i + k, 26.5);
            }
            s.gear.insert(i + k, 4);
            s.rpm.insert(i + k, 7000);
        }
        for j in (i + 201)..s.t_ms.len() {
            s.t_ms[j] += 2000;
        }
        let r = resample(&s, 2000).unwrap();
        for w in r.time_ms.windows(2) {
            assert!(w[1] >= w[0]);
        }
        assert!((r.time_ms[2000] - 102_000.0).abs() < 60.0, "{}", r.time_ms[2000]);
    }
}
