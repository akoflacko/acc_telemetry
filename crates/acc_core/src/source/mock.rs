//! A plausible ACC practice session without the game: a GT3 car on a fast
//! 5.8 km track. Values follow simple physics so that every widget and every
//! analysis step has something real to work with:
//!
//! * the track shape is built from the speed profile (tight where slow), so
//!   the map, the steering and the lateral g agree with the speeds;
//! * the session starts in the pit box: lap 1 is an out lap;
//! * a repeating schedule of 8 laps: lap 4 is invalidated (track limits),
//!   lap 6 is an in lap that ends with a pit stop, lap 7 is an out lap;
//! * lap times vary, fuel drains, tyres warm up through the 26–27 psi window,
//!   and a yellow flag shows on every 3rd lap.

// `libm` rather than the `f32` methods, which use the math library of the OS:
// the recorded mock session must come out the same everywhere.
use libm::{atan2f, cosf, expf, powf, sincosf, sinf};
use std::f32::consts::{PI, TAU};
use std::sync::OnceLock;
use std::time::{Duration, Instant};

use crate::convert::to_wide;
use crate::shm::{Page, RawPages, SPageFileGraphic, SPageFilePhysics, SPageFileStatic, ShmError};

use super::Source;

const TRACK_LENGTH_M: f32 = 5793.0;
const MAX_RPM: i32 = 9250;
const MAX_FUEL_L: f32 = 120.0;
const FUEL_PER_LAP_L: f32 = 2.9;
const V_MAX_KMH: f32 = 272.0;
const PIT_LIMIT_KMH: f32 = 60.0;
/// Where the pit lane joins and leaves the track (normalised position).
const PIT_ENTRY: f32 = 0.955;
const PIT_EXIT: f32 = 0.06;
/// Time standing in the pit box.
const PIT_STOP: Duration = Duration::from_secs(5);
/// Sector boundaries.
const SECTORS: [f32; 2] = [0.32, 0.68];
/// (position on the lap, minimum speed in km/h).
const CORNERS: [(f32, f32); 7] = [
    (0.085, 82.0),
    (0.22, 178.0),
    (0.335, 96.0),
    (0.445, 168.0),
    (0.505, 148.0),
    (0.68, 172.0),
    (0.875, 186.0),
];
/// Upper speed bound of each gear, km/h.
const GEAR_TOP_KMH: [f32; 6] = [88.0, 124.0, 160.0, 196.0, 234.0, 280.0];
/// Simulation step; real time is integrated in steps of this size.
const STEP: Duration = Duration::from_millis(5);
/// Laps of the repeating schedule (1-based lap number within the cycle).
const CYCLE: i32 = 8;
const INVALID_LAP: i32 = 4;
const IN_LAP: i32 = 6;
const G: f32 = 9.81;

/// Speed profile of the reference lap, km/h at normalised position `x`.
fn profile_kmh(x: f32) -> f32 {
    CORNERS.iter().fold(V_MAX_KMH, |v, &(c, v_min)| {
        // Braking zone before the apex is shorter than the exit.
        let d = x - c;
        let width = if d < 0.0 { 0.032 } else { 0.065 };
        let k = (d.abs() / width).min(1.0);
        v.min(v_min + (V_MAX_KMH - v_min) * powf(k, 0.75))
    })
}

/// Lap time multiplier of lap `k` (1.0 = reference pace).
fn pace(k: i32) -> f32 {
    1.0 + 0.009 * sinf(k as f32 * 2.3) + 0.004 * cosf(k as f32 * 0.7)
}

/// Track centre line, built once: `GEOMETRY_POINTS` points evenly spaced by
/// distance, with the curvature at each.
struct Geometry {
    xz: Vec<(f32, f32)>,
    curvature: Vec<f32>,
}

const GEOMETRY_POINTS: usize = 4096;

fn geometry() -> &'static Geometry {
    static GEOMETRY: OnceLock<Geometry> = OnceLock::new();
    GEOMETRY.get_or_init(|| {
        let n = GEOMETRY_POINTS;
        let ds = TRACK_LENGTH_M / n as f32;
        // Curvature that a 2 g car needs at the profile speed: tight where slow.
        let raw: Vec<f32> = (0..n)
            .map(|i| {
                let v = profile_kmh(i as f32 / n as f32) / 3.6;
                (2.0 * G / (v * v)).max(0.0) - 2.0 * G / ((V_MAX_KMH / 3.6).powi(2))
            })
            .collect();
        // Scale so the heading turns exactly once around.
        let total: f32 = raw.iter().sum::<f32>() * ds;
        let curvature: Vec<f32> = raw.iter().map(|k| k * TAU / total).collect();
        let (mut x, mut z, mut heading) = (0.0f32, 0.0f32, 0.0f32);
        let mut xz = Vec::with_capacity(n);
        for k in &curvature {
            xz.push((x, z));
            heading += k * ds;
            x += cosf(heading) * ds;
            z += sinf(heading) * ds;
        }
        // Close the loop: spread the end gap along the lap, then scale back to
        // the track length (closing shortens it a little).
        let (gx, gz) = (x - xz[0].0, z - xz[0].1);
        for (i, p) in xz.iter_mut().enumerate() {
            let f = i as f32 / n as f32;
            p.0 -= gx * f;
            p.1 -= gz * f;
        }
        let length: f32 = (0..n)
            .map(|i| {
                let (a, b) = (xz[i], xz[(i + 1) % n]);
                ((b.0 - a.0).powi(2) + (b.1 - a.1).powi(2)).sqrt()
            })
            .sum();
        let scale = TRACK_LENGTH_M / length;
        for p in &mut xz {
            p.0 = p.0 * scale - 340.0;
            p.1 = p.1 * scale + 333.0;
        }
        Geometry { xz, curvature }
    })
}

fn sample_geometry(pos: f32) -> ((f32, f32), f32) {
    let g = geometry();
    let n = GEOMETRY_POINTS;
    let f = pos.rem_euclid(1.0) * n as f32;
    let i = (f as usize).min(n - 1);
    let j = (i + 1) % n;
    let t = f - i as f32;
    let (a, b) = (g.xz[i], g.xz[j]);
    ((a.0 + (b.0 - a.0) * t, a.1 + (b.1 - a.1) * t), g.curvature[i])
}

/// Where the car is in the session.
#[derive(Debug, Clone, Copy, PartialEq)]
enum Phase {
    /// Standing in the pit box; leaves when the time is up.
    PitBox { left: Duration },
    /// Driving (on track or in the pit lane).
    Driving,
}

/// Simulated telemetry source. See the module docs.
#[derive(Debug)]
pub struct MockSource {
    connected: bool,
    realtime: bool,
    /// Simulated seconds per real second.
    speedup: f32,
    last_sync: Instant,
    packet: i32,
    /// Seconds since start.
    t: f32,
    x: f32,
    phase: Phase,
    lap_ms: f32,
    /// Completed laps.
    laps: i32,
    last_ms: i32,
    best_ms: i32,
    best_pace: f32,
    lap_valid: bool,
    last_sector_ms: i32,
    sector_started_ms: f32,
    sector: i32,
    fuel: f32,
    speed: f32,
    accel: f32,
    gear: i32,
    brake_temp: [f32; 4],
    gas: f32,
    brake: f32,
}

impl Default for MockSource {
    fn default() -> Self {
        Self::new()
    }
}

impl MockSource {
    /// A simulator that follows wall-clock time.
    #[must_use]
    pub fn new() -> Self {
        Self {
            connected: false,
            realtime: true,
            speedup: 1.0,
            last_sync: Instant::now(),
            packet: 0,
            t: 0.0,
            x: 0.0,
            phase: Phase::PitBox { left: Duration::from_secs(2) },
            lap_ms: 0.0,
            laps: 0,
            last_ms: i32::MAX,
            best_ms: i32::MAX,
            best_pace: f32::MAX,
            lap_valid: true,
            last_sector_ms: 0,
            sector_started_ms: 0.0,
            sector: 0,
            fuel: 64.0,
            speed: 0.0,
            accel: 0.0,
            gear: 1,
            brake_temp: [120.0; 4],
            gas: 0.0,
            brake: 0.0,
        }
    }

    /// A wall-clock simulator running `speedup` times faster (tests, demos).
    #[must_use]
    pub fn with_speedup(speedup: f32) -> Self {
        Self { speedup: speedup.max(0.01), ..Self::new() }
    }

    /// A simulator that only moves on [`MockSource::step`] (tests, fixtures).
    #[must_use]
    pub fn manual() -> Self {
        Self { realtime: false, ..Self::new() }
    }

    fn sync(&mut self) {
        if !self.realtime {
            return;
        }
        let now = Instant::now();
        // After a long stall (debugger, sleep) do not replay minutes of driving.
        let elapsed = now.duration_since(self.last_sync).min(Duration::from_secs(1));
        self.last_sync = now;
        self.step(elapsed.mul_f32(self.speedup));
    }

    /// Advances the simulation by `dt`.
    pub fn step(&mut self, dt: Duration) {
        let mut left = dt;
        while !left.is_zero() {
            let h = left.min(STEP);
            self.integrate(h.as_secs_f32());
            left -= h;
        }
        self.packet = self.packet.wrapping_add(1);
    }

    /// 1-based lap number within the schedule cycle.
    fn cycle_lap(&self) -> i32 {
        self.laps % CYCLE + 1
    }

    fn in_pit_lane(&self) -> bool {
        matches!(self.phase, Phase::PitBox { .. })
            || (self.cycle_lap() == IN_LAP && self.x >= PIT_ENTRY)
            || ((self.cycle_lap() == IN_LAP + 1 || self.laps == 0) && self.x < PIT_EXIT)
    }

    fn integrate(&mut self, dt: f32) {
        if let Phase::PitBox { left } = self.phase {
            self.speed = 0.0;
            self.gas = 0.0;
            self.brake = 1.0;
            self.gear = 1;
            self.accel = 0.0;
            self.t += dt;
            self.lap_ms += dt * 1000.0;
            match left.checked_sub(Duration::from_secs_f32(dt)) {
                Some(rest) if !rest.is_zero() => self.phase = Phase::PitBox { left: rest },
                _ => {
                    self.phase = Phase::Driving;
                    self.fuel = self.fuel.max(MAX_FUEL_L * 0.5);
                }
            }
            return;
        }

        let p = pace(self.laps);
        // Slow down for the pit lane before the entry line, like a driver would.
        let pitting = self.cycle_lap() == IN_LAP && self.x >= PIT_ENTRY - 0.035;
        let limit = if self.in_pit_lane() || pitting { PIT_LIMIT_KMH } else { f32::MAX };
        let target = (profile_kmh(self.x) / p).min(limit);
        let ahead = (profile_kmh((self.x + 0.004) % 1.0) / p).min(limit);
        let before = self.speed;
        self.speed += (target - self.speed) * (dt * 8.0).min(1.0);
        self.accel = (self.speed - before) / 3.6 / dt / G;

        let slope = ahead - target;
        let (gas, brake) = if slope < -4.0 {
            (0.0, ((-slope) / 40.0).clamp(0.25, 1.0))
        } else if slope > 2.0 || target > V_MAX_KMH / p - 3.0 || self.speed < target - 5.0 {
            (1.0, 0.0)
        } else {
            (0.55 + slope.clamp(0.0, 2.0) * 0.2, 0.0)
        };
        self.gas += (gas - self.gas) * (dt * 12.0).min(1.0);
        self.brake += (brake - self.brake) * (dt * 15.0).min(1.0);

        let up = GEAR_TOP_KMH.iter().position(|&top| self.speed < top * 0.97).unwrap_or(5) as i32 + 1;
        if up > self.gear || self.speed < GEAR_TOP_KMH[(self.gear - 2).max(0) as usize] * 0.85 {
            self.gear = up;
        }

        for (i, temp) in self.brake_temp.iter_mut().enumerate() {
            let front = if i < 2 { 1.15 } else { 0.85 };
            let heat = self.brake * 900.0 * front;
            *temp += (heat - (*temp - 180.0) * 0.35) * dt;
        }

        let dx = self.speed / 3.6 * dt / TRACK_LENGTH_M;
        self.x += dx;
        self.lap_ms += dt * 1000.0;
        self.t += dt;
        self.fuel = (self.fuel - FUEL_PER_LAP_L * dx).max(0.0);

        // Track limits on the invalid lap of the cycle.
        if self.cycle_lap() == INVALID_LAP && self.x > 0.3 {
            self.lap_valid = false;
        }
        // Sectors.
        let sector = SECTORS.iter().filter(|&&b| self.x >= b).count() as i32;
        if sector != self.sector && self.x < 1.0 {
            self.last_sector_ms = (self.lap_ms - self.sector_started_ms) as i32;
            self.sector_started_ms = self.lap_ms;
            self.sector = sector;
        }

        if self.x >= 1.0 {
            self.cross_line(p);
        }
    }

    fn cross_line(&mut self, pace_now: f32) {
        self.x -= 1.0;
        let was_in_lap = self.cycle_lap() == IN_LAP;
        self.last_ms = self.lap_ms as i32;
        self.last_sector_ms = (self.lap_ms - self.sector_started_ms) as i32;
        // ACC keeps the best among valid laps; out laps start in the pits and are slow anyway.
        if self.lap_valid && self.last_ms < self.best_ms {
            self.best_ms = self.last_ms;
            self.best_pace = pace_now;
        }
        self.laps += 1;
        self.lap_ms = 0.0;
        self.sector_started_ms = 0.0;
        self.sector = 0;
        self.lap_valid = true;
        if was_in_lap {
            // The in lap ends in the pit lane: stop in the box just after the line.
            self.phase = Phase::PitBox { left: PIT_STOP };
            self.speed = 0.0;
        }
    }

    fn rpm(&self) -> i32 {
        if self.speed < 1.0 {
            return 1100;
        }
        let g = (self.gear - 1).clamp(0, 5) as usize;
        let low = if g == 0 { 0.0 } else { GEAR_TOP_KMH[g - 1] * 0.8 };
        let span = (GEAR_TOP_KMH[g] - low).max(1.0);
        let k = ((self.speed - low) / span).clamp(0.0, 1.0);
        (4200.0 + k * (MAX_RPM as f32 + 50.0 - 4200.0)) as i32
    }

    fn physics_page(&self) -> SPageFilePhysics {
        let mut p = SPageFilePhysics::zeroed();
        let warm = 1.0 - expf(-self.t / 90.0);
        let wobble = sinf(self.x * TAU * 3.0);
        let offsets = [0.25, 0.15, -0.2, -0.3];
        let mut pressure = [0.0; 4];
        let mut core = [0.0; 4];
        for i in 0..4 {
            pressure[i] = 24.9 + 2.3 * warm + offsets[i] + 0.12 * wobble;
            core[i] = 62.0 + 26.0 * warm + offsets[i] * 8.0 + 3.0 * wobble;
        }
        let (_, curvature) = sample_geometry(self.x);
        let v = self.speed / 3.6;
        p.packetId = self.packet;
        p.speedKmh = self.speed;
        p.rpms = self.rpm();
        p.gear = self.gear + 1; // shared memory: 0 = R, 1 = N, 2 = first
        p.gas = self.gas;
        p.brake = self.brake;
        p.fuel = self.fuel;
        p.steerAngle = (curvature * 18.0).clamp(-1.0, 1.0);
        p.accG = [v * v * curvature / G, 1.0, self.accel];
        p.wheelsPressure = pressure;
        p.tyreCoreTemperature = core;
        p.brakeTemp = self.brake_temp;
        p.tc = if self.gear <= 3 && self.gas > 0.9 && wobble > 0.6 { 0.35 } else { 0.0 };
        p.abs = if self.brake > 0.8 && wobble < -0.5 { 0.5 } else { 0.0 };
        p.airTemp = 22.0;
        p.roadTemp = 31.0 + 2.0 * sinf(self.t / 600.0);
        p.currentMaxRpm = MAX_RPM as f32;
        p.tyreContactPoint = self.wheel_contacts(curvature);
        p
    }

    /// A GT3-sized car on the line; the rear steps out a little in corners.
    fn wheel_contacts(&self, curvature: f32) -> [[f32; 3]; 4] {
        const FRONT: f32 = 1.45;
        const REAR: f32 = 1.35;
        const HALF_TRACK: f32 = 0.85;
        let ((x, z), _) = sample_geometry(self.x);
        let ((bx, bz), _) = sample_geometry((self.x - 0.0005).rem_euclid(1.0));
        let ((ax, az), _) = sample_geometry((self.x + 0.0005).rem_euclid(1.0));
        let slide = (curvature * self.speed / 60.0).clamp(-0.12, 0.12);
        let (sin, cos) = sincosf(atan2f(az - bz, ax - bx) + slide);
        // Right of the nose is clockwise on a north-up map: (-sin, cos).
        let at = |along: f32, right: f32| {
            [x + cos * along - sin * right, self.height(), z + sin * along + cos * right]
        };
        [at(FRONT, -HALF_TRACK), at(FRONT, HALF_TRACK), at(-REAR, -HALF_TRACK), at(-REAR, HALF_TRACK)]
    }

    fn height(&self) -> f32 {
        -9.9 + 2.0 * sinf(self.x * PI * 2.0)
    }

    fn graphics_page(&self) -> SPageFileGraphic {
        let mut g = SPageFileGraphic::zeroed();
        let ((x, z), _) = sample_geometry(self.x);
        let delta = if self.best_ms == i32::MAX {
            0.0
        } else {
            self.lap_ms * (1.0 - self.best_pace / pace(self.laps))
        };
        g.packetId = self.packet;
        g.status = 2; // ACC_LIVE
        g.session = 0; // ACC_PRACTICE
        g.iCurrentTime = self.lap_ms as i32;
        g.iLastTime = self.last_ms;
        g.iBestTime = self.best_ms;
        g.iDeltaLapTime = delta as i32;
        g.isDeltaPositive = i32::from(delta > 0.0);
        g.position = 3 + self.laps % 3;
        g.completedLaps = self.laps;
        g.fuelXLap = FUEL_PER_LAP_L;
        g.flag = if self.laps % 3 == 2 && (0.42..0.47).contains(&self.x) { 2 } else { 0 };
        g.TC = 3;
        g.ABS = 2;
        g.normalizedCarPosition = self.x;
        g.sessionIndex = 0;
        g.activeCars = 1;
        g.playerCarID = 1001;
        g.carID[0] = 1001;
        g.carCoordinates[0] = [x, self.height(), z];
        g.isValidLap = i32::from(self.lap_valid);
        g.currentSectorIndex = self.sector;
        g.lastSectorTime = self.last_sector_ms;
        g.isInPit = i32::from(matches!(self.phase, Phase::PitBox { .. }));
        g.isInPitLane = i32::from(self.in_pit_lane());
        g.trackGripStatus = 2; // ACC_OPTIMUM
        g.rainIntensity = 0;
        g.sessionTimeLeft = (3_600_000.0 - self.t * 1000.0).max(0.0);
        g.Clock = 14.0 * 3600.0 + self.t;
        g
    }

    fn static_page() -> SPageFileStatic {
        let mut s = SPageFileStatic::zeroed();
        s.smVersion = to_wide("1.9");
        s.acVersion = to_wide("1.10");
        s.carModel = to_wide("porsche_992_gt3_r");
        s.track = to_wide("monza");
        s.maxRpm = MAX_RPM;
        s.maxFuel = MAX_FUEL_L;
        s.numCars = 1;
        s.sectorCount = 3;
        s
    }
}

impl Source for MockSource {
    fn connect(&mut self) -> Result<(), ShmError> {
        self.connected = true;
        Ok(())
    }

    fn disconnect(&mut self) {
        self.connected = false;
    }

    fn is_connected(&self) -> bool {
        self.connected
    }

    fn physics(&mut self) -> Option<SPageFilePhysics> {
        self.sync();
        self.connected.then(|| self.physics_page())
    }

    fn graphics(&mut self) -> Option<SPageFileGraphic> {
        self.sync();
        self.connected.then(|| self.graphics_page())
    }

    fn statics(&mut self) -> Option<SPageFileStatic> {
        self.connected.then(Self::static_page)
    }

    fn raw(&mut self) -> Option<RawPages> {
        self.connected.then(|| RawPages {
            physics: self.physics_page().to_bytes(),
            graphics: self.graphics_page().to_bytes(),
            statics: Self::static_page().to_bytes(),
        })
    }

    fn is_mock(&self) -> bool {
        true
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::convert;

    #[test]
    fn values_stay_plausible_over_a_schedule_cycle() {
        let mut m = MockSource::manual();
        m.connect().unwrap();
        let mut saw = (false, false, false, false); // brake, pit, pit lane, invalid
        let mut gears = std::collections::BTreeSet::new();
        for _ in 0..(9 * 100 * 30) {
            m.step(Duration::from_millis(33));
            let p = convert::physics(&m.physics().unwrap());
            let g = convert::graphics(&m.graphics().unwrap());
            assert!((0.0..=290.0).contains(&p.speed_kmh), "speed {}", p.speed_kmh);
            assert!((1..=6).contains(&p.gear), "gear {}", p.gear);
            assert!(p.rpm > 1000 && p.rpm <= MAX_RPM + 100, "rpm {}", p.rpm);
            assert!(p.fuel > 0.0);
            if g.in_pit_lane {
                assert!(p.speed_kmh <= PIT_LIMIT_KMH + 1.0, "pit lane speed {}", p.speed_kmh);
            }
            assert!(g.car_position.is_some());
            saw.0 |= p.brake > 0.5;
            saw.1 |= g.in_pit;
            saw.2 |= g.in_pit_lane && !g.in_pit;
            saw.3 |= !g.is_valid_lap;
            gears.insert(p.gear);
        }
        assert_eq!(saw, (true, true, true, true));
        assert!(gears.len() >= 4, "gears used: {gears:?}");
        assert!(m.laps >= 7, "completed {} laps", m.laps);
        assert!(m.best_ms > 85_000 && m.best_ms < 120_000, "best {}", m.best_ms);
    }

    #[test]
    fn geometry_is_a_closed_loop_of_the_right_length() {
        let g = geometry();
        let mut length = 0.0;
        for i in 0..GEOMETRY_POINTS {
            let (a, b) = (g.xz[i], g.xz[(i + 1) % GEOMETRY_POINTS]);
            length += ((b.0 - a.0).powi(2) + (b.1 - a.1).powi(2)).sqrt();
        }
        assert!((length - TRACK_LENGTH_M).abs() / TRACK_LENGTH_M < 0.01, "length {length}");
    }
}
