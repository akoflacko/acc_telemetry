//! A plausible ACC session without the game: a GT3 car lapping a fast
//! 5.8 km track. Values follow simple physics so that every widget on the
//! dashboard moves: gears and revs follow speed, pedals follow the speed
//! profile, fuel drains, tyres warm up and pressures pass through the
//! 26-27 psi window, lap times vary and a yellow flag appears every 3rd lap.

use std::f32::consts::TAU;
use std::time::{Duration, Instant};

use crate::convert::to_wide;
use crate::shm::{Page, RawPages, SPageFileGraphic, SPageFilePhysics, SPageFileStatic, ShmError};

use super::Source;

const TRACK_LENGTH_M: f32 = 5793.0;
const MAX_RPM: i32 = 9250;
const MAX_FUEL_L: f32 = 120.0;
const FUEL_PER_LAP_L: f32 = 2.9;
const V_MAX_KMH: f32 = 272.0;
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

/// Speed profile of the reference lap, km/h at normalised position `x`.
fn profile_kmh(x: f32) -> f32 {
    CORNERS.iter().fold(V_MAX_KMH, |v, &(c, v_min)| {
        // Braking zone before the apex is shorter than the exit.
        let d = x - c;
        let width = if d < 0.0 { 0.032 } else { 0.065 };
        let k = (d.abs() / width).min(1.0);
        v.min(v_min + (V_MAX_KMH - v_min) * k.powf(0.75))
    })
}

/// Lap time multiplier of lap `k` (1.0 = reference pace).
fn pace(k: i32) -> f32 {
    1.0 + 0.009 * (k as f32 * 2.3).sin() + 0.004 * (k as f32 * 0.7).cos()
}

/// Simulated telemetry source. See the module docs.
#[derive(Debug)]
pub struct MockSource {
    connected: bool,
    realtime: bool,
    last_sync: Instant,
    packet: i32,
    /// Seconds since start.
    t: f32,
    x: f32,
    lap_ms: f32,
    laps: i32,
    last_ms: i32,
    best_ms: i32,
    best_pace: f32,
    fuel: f32,
    speed: f32,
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
        let reference = Self::reference_lap_ms();
        let mut s = Self {
            connected: false,
            realtime: true,
            last_sync: Instant::now(),
            packet: 0,
            t: 0.0,
            x: 0.0,
            lap_ms: 0.0,
            laps: 2,
            last_ms: (reference * pace(1)) as i32,
            best_ms: 0,
            best_pace: pace(0).min(pace(1)),
            fuel: 64.0,
            speed: profile_kmh(0.0),
            gear: 6,
            brake_temp: [320.0; 4],
            gas: 1.0,
            brake: 0.0,
        };
        s.best_ms = (reference * s.best_pace) as i32;
        s
    }

    /// A simulator that only moves on [`MockSource::step`] (for tests).
    #[must_use]
    pub fn manual() -> Self {
        Self { realtime: false, ..Self::new() }
    }

    /// Lap time of the reference profile, ms.
    fn reference_lap_ms() -> f32 {
        let dt = STEP.as_secs_f32();
        let (mut x, mut t) = (0.0f32, 0.0f32);
        while x < 1.0 {
            x += profile_kmh(x) / 3.6 * dt / TRACK_LENGTH_M;
            t += dt;
        }
        t * 1000.0
    }

    fn sync(&mut self) {
        if !self.realtime {
            return;
        }
        let now = Instant::now();
        let mut elapsed = now.duration_since(self.last_sync);
        // After a long stall (debugger, sleep) do not replay minutes of driving.
        elapsed = elapsed.min(Duration::from_secs(1));
        self.last_sync = now;
        self.step(elapsed);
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

    fn integrate(&mut self, dt: f32) {
        let p = pace(self.laps);
        let target = profile_kmh(self.x) / p;
        let ahead = profile_kmh((self.x + 0.004) % 1.0) / p;
        self.speed += (target - self.speed) * (dt * 8.0).min(1.0);

        let slope = ahead - target;
        let (gas, brake) = if slope < -4.0 {
            (0.0, ((-slope) / 40.0).clamp(0.25, 1.0))
        } else if slope > 2.0 || target > V_MAX_KMH / p - 3.0 {
            (1.0, 0.0)
        } else {
            (0.55 + slope.clamp(0.0, 2.0) * 0.2, 0.0)
        };
        self.gas += (gas - self.gas) * (dt * 12.0).min(1.0);
        self.brake += (brake - self.brake) * (dt * 15.0).min(1.0);

        let up = GEAR_TOP_KMH.iter().position(|&top| self.speed < top * 0.97).unwrap_or(5) as i32 + 1;
        // Hysteresis: downshift only once clearly below the lower gear's range.
        if up > self.gear || self.speed < GEAR_TOP_KMH[(self.gear - 2).max(0) as usize] * 0.85 {
            self.gear = up;
        }

        for (i, temp) in self.brake_temp.iter_mut().enumerate() {
            let front = if i < 2 { 1.15 } else { 0.85 };
            let heat = self.brake * 900.0 * front;
            *temp += (heat - (*temp - 180.0) * 0.35) * dt;
        }

        self.x += self.speed / 3.6 * dt / TRACK_LENGTH_M;
        self.lap_ms += dt * 1000.0;
        self.t += dt;
        self.fuel = (self.fuel - FUEL_PER_LAP_L * self.speed / 3.6 * dt / TRACK_LENGTH_M).max(0.0);
        if self.fuel <= 0.5 {
            self.fuel = MAX_FUEL_L * 0.6; // "refuelled": keep the demo going
        }

        if self.x >= 1.0 {
            self.x -= 1.0;
            self.last_ms = self.lap_ms as i32;
            if self.last_ms < self.best_ms {
                self.best_ms = self.last_ms;
                self.best_pace = p;
            }
            self.lap_ms = 0.0;
            self.laps += 1;
        }
    }

    fn rpm(&self) -> i32 {
        let g = (self.gear - 1).clamp(0, 5) as usize;
        let low = if g == 0 { 0.0 } else { GEAR_TOP_KMH[g - 1] * 0.8 };
        let span = (GEAR_TOP_KMH[g] - low).max(1.0);
        let k = ((self.speed - low) / span).clamp(0.0, 1.0);
        (4200.0 + k * (MAX_RPM as f32 + 50.0 - 4200.0)) as i32
    }

    fn physics_page(&self) -> SPageFilePhysics {
        let mut p = SPageFilePhysics::zeroed();
        let warm = 1.0 - (-self.t / 90.0).exp();
        let wobble = (self.x * TAU * 3.0).sin();
        let offsets = [0.25, 0.15, -0.2, -0.3];
        let mut pressure = [0.0; 4];
        let mut core = [0.0; 4];
        for i in 0..4 {
            pressure[i] = 24.9 + 2.3 * warm + offsets[i] + 0.12 * wobble;
            core[i] = 62.0 + 26.0 * warm + offsets[i] * 8.0 + 3.0 * wobble;
        }
        p.packetId = self.packet;
        p.speedKmh = self.speed;
        p.rpms = self.rpm();
        p.gear = self.gear + 1; // shared memory: 0 = R, 1 = N, 2 = first
        p.gas = self.gas;
        p.brake = self.brake;
        p.fuel = self.fuel;
        p.wheelsPressure = pressure;
        p.tyreCoreTemperature = core;
        p.brakeTemp = self.brake_temp;
        p.tc = if self.gear <= 3 && self.gas > 0.9 && wobble > 0.6 { 0.35 } else { 0.0 };
        p.abs = if self.brake > 0.8 && wobble < -0.5 { 0.5 } else { 0.0 };
        p.currentMaxRpm = MAX_RPM as f32;
        p
    }

    fn graphics_page(&self) -> SPageFileGraphic {
        let mut g = SPageFileGraphic::zeroed();
        let pace_now = pace(self.laps);
        let delta = self.lap_ms * (1.0 - self.best_pace / pace_now);
        g.packetId = self.packet;
        g.status = 2; // ACC_LIVE
        g.session = 2; // ACC_RACE
        g.iCurrentTime = self.lap_ms as i32;
        g.iLastTime = self.last_ms;
        g.iBestTime = self.best_ms;
        g.iDeltaLapTime = delta as i32;
        g.isDeltaPositive = i32::from(delta > 0.0);
        g.position = 3 + self.laps % 3;
        g.completedLaps = self.laps;
        g.fuelXLap = FUEL_PER_LAP_L;
        g.flag = if self.laps % 3 == 0 && (0.42..0.47).contains(&self.x) { 2 } else { 0 };
        g.TC = 3;
        g.ABS = 2;
        g.normalizedCarPosition = self.x;
        g.sessionIndex = 0;
        g.activeCars = 24;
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
        s.numCars = 24;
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
    fn values_stay_plausible_over_several_laps() {
        let mut m = MockSource::manual();
        m.connect().unwrap();
        let start_laps = m.laps;
        let mut saw_brake = false;
        let mut gears = std::collections::BTreeSet::new();
        for _ in 0..(400 * 30) {
            m.step(Duration::from_millis(33));
            let p = convert::physics(&m.physics().unwrap());
            let g = convert::graphics(&m.graphics().unwrap());
            assert!((0.0..=290.0).contains(&p.speed_kmh), "speed {}", p.speed_kmh);
            assert!((1..=6).contains(&p.gear), "gear {}", p.gear);
            assert!(p.rpm > 3000 && p.rpm <= MAX_RPM + 100, "rpm {}", p.rpm);
            assert!(p.fuel > 0.0);
            assert!(g.best_lap_ms > 90_000 && g.best_lap_ms < 130_000, "best {}", g.best_lap_ms);
            assert!(g.delta_lap_ms.abs() < 5_000);
            saw_brake |= p.brake > 0.5;
            gears.insert(p.gear);
        }
        assert!(saw_brake);
        assert!(gears.len() >= 4, "gears used: {gears:?}");
        assert!(m.laps >= start_laps + 3, "completed {} laps", m.laps - start_laps);
    }
}
