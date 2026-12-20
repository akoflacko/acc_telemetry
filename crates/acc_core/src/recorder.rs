//! Lap recorder: turns the stream of live samples into laps.
//!
//! * Every live tick (100 Hz by default) appends one sample to the current
//!   lap buffer.
//! * A lap closes when `completedLaps` grows. Its time is `iLastTime`, which
//!   ACC may publish a few frames after the counter: the closed lap waits
//!   (up to [`LAST_TIME_WAIT`]) for a new `iLastTime`, then falls back to the
//!   last `iCurrentTime` seen.
//! * ACC restarts the lap timer at the line up to a few frames before it
//!   counts the lap, so the buffer is split where `iCurrentTime` restarts and
//!   waits ([`COUNTER_WAIT_MS`]) for the counter. The line after an out lap
//!   from the box (session start, return to the pits) is never counted: that
//!   lap is reported without a time, numbered by the laps completed so far.
//! * Returning to the pits from the menu drops the lap being driven and starts
//!   an out lap.
//! * Flags: out lap (started in the pit lane), in lap (ended in the pit lane),
//!   pit (stopped in the box), invalid (`isValidLap` dropped), incomplete
//!   (recording started mid-lap, or the position jumped).
//! * A new session (track, car, session type or index changes, or the lap
//!   counter goes back) drops the unfinished lap and starts a new session.

use std::time::Duration;

use crate::pb::{self, lap};

/// How long a closed lap waits for ACC to publish its `iLastTime`.
pub const LAST_TIME_WAIT: Duration = Duration::from_secs(2);
/// A lap counts as started at the line when its first sample is this early.
pub const START_GRACE_MS: i32 = 1500;
/// Validity flags in the first moments of a lap may still belong to the
/// previous lap.
pub const VALIDITY_GRACE_MS: i32 = 300;
/// A position jump larger than this (fraction of a lap) means a teleport
/// (back to the pits, restart): the lap is incomplete.
pub const MAX_POSITION_GAP: f32 = 0.05;

/// How long after the lap timer restarts `completedLaps` may still grow.
pub const COUNTER_WAIT_MS: i32 = 1000;
/// Shorter uncounted fragments are not laps.
pub const MIN_UNCOUNTED_LAP_MS: i32 = 10_000;
/// On timeout an unchanged `iLastTime` this close to the last sample is a
/// repeated lap time, not a missing one.
pub const REPEATED_TIME_TOLERANCE_MS: i32 = 200;

/// The session a lap belongs to.
#[derive(Debug, Clone, PartialEq)]
pub struct SessionMeta {
    pub track: String,
    pub car_model: String,
    pub session_type: pb::SessionType,
    pub session_index: i32,
    pub sector_count: i32,
}

/// Classification of a lap.
#[derive(Debug, Clone, Copy, PartialEq, Eq, Default)]
#[allow(clippy::struct_excessive_bools)]
pub struct LapFlags {
    /// `isValidLap` never dropped.
    pub valid: bool,
    /// Recorded from line to line without jumps.
    pub complete: bool,
    /// Started in the pit lane.
    pub out_lap: bool,
    /// Ended in the pit lane.
    pub in_lap: bool,
    /// Stopped in the pit box during the lap.
    pub pit: bool,
}

impl LapFlags {
    /// Whether the lap may be a best lap / theoretical best contributor.
    #[must_use]
    pub fn is_clean(self) -> bool {
        self.valid && self.complete && !self.out_lap && !self.in_lap && !self.pit
    }
}

/// A finished lap.
#[derive(Debug, Clone, PartialEq)]
pub struct RecordedLap {
    /// `completedLaps` after the lap: 1-based for counted laps; an out lap ACC
    /// does not count has the number of the lap before it (0 at the start).
    pub lap_number: i32,
    /// `iLastTime`, ms; `None` when ACC did not time the lap (uncounted out lap).
    pub lap_time_ms: Option<i32>,
    /// ms per sector; empty when the sectors were not all seen.
    pub sector_ms: Vec<i32>,
    pub flags: LapFlags,
    pub conditions: lap::LapConditions,
    pub samples: lap::LapSamples,
    /// Distance driven along the X/Z path, m.
    pub track_length_m: f32,
}

/// What the recorder reports.
#[derive(Debug, Clone, PartialEq)]
pub enum RecorderEvent {
    SessionStarted(SessionMeta),
    LapCompleted(Box<RecordedLap>),
}

#[derive(Debug, Default)]
#[allow(clippy::struct_excessive_bools)]
struct LapBuffer {
    samples: lap::LapSamples,
    started_at_line: bool,
    started_in_pit_lane: bool,
    ended_in_pit_lane: bool,
    pit: bool,
    invalid: bool,
    jumped: bool,
    last_pos: Option<f32>,
    last_sector: i32,
    sector_starts: Vec<i32>,
    last_t_ms: i32,
    conditions: lap::LapConditions,
    /// A sample came without wheel contacts: the heading column is dropped.
    pose_missing: bool,
}

/// Direction and axle geometry of the car from its wheel contacts alone: the
/// car position comes from another memory page, up to a frame older, which is
/// more than a metre at speed. It is taken to be midway between the axles
/// (within 0.1 m on a standing car).
#[derive(Debug, Clone, Copy, PartialEq)]
pub struct CarPose {
    /// Direction of the nose, rad: `atan2(dz, dx)`.
    pub heading: f32,
    /// From the car position to the front / rear axle, m.
    pub front_axle_m: f32,
    pub rear_axle_m: f32,
    /// Between the left and right tyres, m.
    pub track_width_m: f32,
}

impl CarPose {
    /// `None` without contacts, or when they do not look like a car.
    #[must_use]
    pub fn new(contacts: Option<&pb::WheelContacts>) -> Option<Self> {
        let c = contacts?;
        let (fl, fr, rl, rr) = (c.front_left?, c.front_right?, c.rear_left?, c.rear_right?);
        let mid = |a: pb::Vector3, b: pb::Vector3| (f32::midpoint(a.x, b.x), f32::midpoint(a.z, b.z));
        let (front, rear) = (mid(fl, fr), mid(rl, rr));
        let (dx, dz) = (front.0 - rear.0, front.1 - rear.1);
        let wheelbase = dx.hypot(dz);
        if !(1.5..=4.5).contains(&wheelbase) {
            return None;
        }
        Some(Self {
            heading: dz.atan2(dx),
            front_axle_m: wheelbase / 2.0,
            rear_axle_m: wheelbase / 2.0,
            track_width_m: (fr.x - fl.x).hypot(fr.z - fl.z),
        })
    }
}

impl LapBuffer {
    /// Back in the pits without driving there (menu, teleport).
    fn returned_to_pits(&self, g: &pb::Graphics) -> bool {
        g.in_pit_lane
            && !self.ended_in_pit_lane
            && self
                .last_pos
                .is_some_and(|last| position_gap(last, g.normalized_car_position) > MAX_POSITION_GAP)
    }

    /// `iCurrentTime` started again: the car crossed the line.
    fn timer_restarted(&self, g: &pb::Graphics) -> bool {
        self.last_t_ms >= START_GRACE_MS && g.current_lap_ms < START_GRACE_MS
    }

    /// The finished lap; `sector_ms` holds the boundaries, turned into times
    /// once the lap time is known.
    fn into_lap(mut self, lap_number: i32) -> RecordedLap {
        if self.pose_missing {
            self.samples.heading.clear();
        }
        let flags = LapFlags {
            valid: !self.invalid,
            complete: self.started_at_line && !self.jumped && self.samples.t_ms.len() > 1,
            out_lap: self.started_in_pit_lane,
            in_lap: self.ended_in_pit_lane,
            pit: self.pit,
        };
        RecordedLap {
            lap_number,
            lap_time_ms: None,
            sector_ms: self.sector_starts,
            flags,
            conditions: self.conditions,
            track_length_m: path_length(&self.samples),
            samples: self.samples,
        }
    }
}

/// Distance between two positions, across the finish line if shorter.
fn position_gap(a: f32, b: f32) -> f32 {
    let d = (a - b).abs();
    if d > 0.5 { 1.0 - d } else { d }
}

#[derive(Debug)]
struct PendingLap {
    lap: RecordedLap,
    /// `iLastTime` before the lap closed.
    previous_last_ms: i32,
    /// Fallback lap time: the last `iCurrentTime` of the lap.
    fallback_ms: i32,
    waited: u32,
}

/// See the module docs.
#[derive(Debug)]
pub struct Recorder {
    sample_rate_hz: u32,
    statics: Option<pb::StaticInfo>,
    session: Option<SessionMeta>,
    completed: Option<i32>,
    last_lap_ms: i32,
    buffer: Option<LapBuffer>,
    /// The lap that ended when the timer restarted, not counted by ACC yet.
    crossed: Option<LapBuffer>,
    pending: Option<PendingLap>,
}

impl Recorder {
    #[must_use]
    pub fn new(sample_rate_hz: u32) -> Self {
        Self {
            sample_rate_hz: sample_rate_hz.max(1),
            statics: None,
            session: None,
            completed: None,
            last_lap_ms: 0,
            buffer: None,
            crossed: None,
            pending: None,
        }
    }

    /// Static info of the session (car, track); samples before it are ignored.
    pub fn on_static(&mut self, statics: &pb::StaticInfo) {
        self.statics = Some(statics.clone());
    }

    /// Feeds one live sample.
    pub fn push(&mut self, physics: &pb::Physics, graphics: &pb::Graphics) -> Vec<RecorderEvent> {
        let mut events = Vec::new();
        let Some(statics) = &self.statics else { return events };
        let meta = SessionMeta {
            track: statics.track.clone(),
            car_model: statics.car_model.clone(),
            session_type: graphics.session(),
            session_index: graphics.session_index,
            sector_count: statics.sector_count,
        };
        let restarted = self.completed.is_some_and(|c| graphics.completed_laps < c);
        if self.session.as_ref() != Some(&meta) || restarted {
            self.finish_pending(&mut events, None);
            self.report_uncounted(&mut events);
            self.buffer = None;
            self.completed = None;
            self.session = Some(meta.clone());
            events.push(RecorderEvent::SessionStarted(meta));
        }

        // A closed lap waiting for its iLastTime.
        if self.pending.is_some() {
            let fresh = (graphics.last_lap_ms > 0
                && self.pending.as_ref().is_some_and(|p| graphics.last_lap_ms != p.previous_last_ms))
            .then_some(graphics.last_lap_ms);
            let timed_out = self.pending.as_ref().is_some_and(|p| {
                Duration::from_secs(u64::from(p.waited)) / self.sample_rate_hz >= LAST_TIME_WAIT
            });
            if fresh.is_some() || timed_out {
                let repeated = self.pending.as_ref().is_some_and(|p| {
                    (graphics.last_lap_ms - p.fallback_ms).abs() <= REPEATED_TIME_TOLERANCE_MS
                });
                let time = fresh.or_else(|| repeated.then_some(graphics.last_lap_ms));
                self.finish_pending(&mut events, time);
            } else if let Some(p) = &mut self.pending {
                p.waited += 1;
            }
        }

        if self.buffer.as_ref().is_some_and(|b| b.returned_to_pits(graphics)) {
            self.buffer = Some(self.start_buffer(graphics));
        } else if self.buffer.as_ref().is_some_and(|b| b.timer_restarted(graphics)) {
            self.report_uncounted(&mut events);
            self.crossed = self.buffer.replace(self.start_buffer(graphics));
        }
        match self.completed {
            Some(c) if graphics.completed_laps > c => {
                // The line was seen already when the timer restarted; otherwise it is here.
                let ended = match self.crossed.take() {
                    Some(buffer) => Some(buffer),
                    None => self.buffer.replace(self.start_buffer(graphics)),
                };
                if let Some(buffer) = ended {
                    self.close(buffer, graphics.completed_laps, &mut events);
                }
            }
            None => self.buffer = Some(self.start_buffer(graphics)),
            Some(_) if graphics.current_lap_ms >= COUNTER_WAIT_MS => self.report_uncounted(&mut events),
            Some(_) => {}
        }
        self.completed = Some(graphics.completed_laps);
        if graphics.last_lap_ms > 0 && self.pending.is_none() {
            self.last_lap_ms = graphics.last_lap_ms;
        }
        if let Some(buffer) = &mut self.buffer {
            append(buffer, physics, graphics);
        }
        events
    }

    fn start_buffer(&self, g: &pb::Graphics) -> LapBuffer {
        LapBuffer {
            samples: lap::LapSamples { sample_rate_hz: self.sample_rate_hz, ..Default::default() },
            started_at_line: g.current_lap_ms < START_GRACE_MS,
            started_in_pit_lane: g.in_pit_lane,
            last_sector: g.current_sector,
            ..LapBuffer::default()
        }
    }

    /// Reports the lap that ended at the line without being counted, if any.
    fn report_uncounted(&mut self, events: &mut Vec<RecorderEvent>) {
        let Some(buffer) = self.crossed.take() else { return };
        let t = &buffer.samples.t_ms;
        let recorded_ms = t.last().zip(t.first()).map_or(0, |(last, first)| last - first);
        if recorded_ms < MIN_UNCOUNTED_LAP_MS {
            return;
        }
        self.finish_pending(events, None);
        let lap = buffer.into_lap(self.completed.unwrap_or_default());
        events.push(RecorderEvent::LapCompleted(Box::new(RecordedLap { sector_ms: Vec::new(), ..lap })));
    }

    fn close(&mut self, buffer: LapBuffer, lap_number: i32, events: &mut Vec<RecorderEvent>) {
        // A lap still pending when the next one closes (very short lap): finish it.
        self.finish_pending(events, None);
        let fallback_ms = buffer.last_t_ms;
        let lap = buffer.into_lap(lap_number);
        self.pending = Some(PendingLap { lap, previous_last_ms: self.last_lap_ms, fallback_ms, waited: 0 });
    }

    fn finish_pending(&mut self, events: &mut Vec<RecorderEvent>, lap_time_ms: Option<i32>) {
        let Some(pending) = self.pending.take() else { return };
        let mut lap = pending.lap;
        let time = lap_time_ms.or((pending.fallback_ms > 0).then_some(pending.fallback_ms));
        if let Some(t) = lap_time_ms {
            self.last_lap_ms = t;
        }
        lap.lap_time_ms = time;
        let sector_count = self.session.as_ref().map_or(0, |s| s.sector_count);
        lap.sector_ms = sector_times(&lap.sector_ms, time, sector_count);
        events.push(RecorderEvent::LapCompleted(Box::new(lap)));
    }

    /// Ends the session: an unfinished lap is dropped, a pending one is
    /// reported with its fallback time.
    pub fn flush(&mut self) -> Vec<RecorderEvent> {
        let mut events = Vec::new();
        self.finish_pending(&mut events, None);
        self.report_uncounted(&mut events);
        self.buffer = None;
        events
    }
}

fn append(b: &mut LapBuffer, p: &pb::Physics, g: &pb::Graphics) {
    let s = &mut b.samples;
    let t = g.current_lap_ms;
    let pos = g.normalized_car_position;
    b.jumped |= b.last_pos.is_some_and(|last| position_gap(last, pos) > MAX_POSITION_GAP);
    b.last_pos = Some(pos);
    if g.current_sector != b.last_sector {
        if g.current_sector == b.last_sector + 1 {
            b.sector_starts.push(t);
        }
        b.last_sector = g.current_sector;
    }
    if t >= VALIDITY_GRACE_MS && !g.is_valid_lap {
        b.invalid = true;
    }
    b.pit |= g.in_pit;
    b.ended_in_pit_lane = g.in_pit_lane;
    b.last_t_ms = t;
    let position = g.car_position.unwrap_or_default();
    let acc = p.acc_g.unwrap_or_default();
    let pressure = p.tyre_pressure.unwrap_or_default();
    let temp = p.tyre_core_temp.unwrap_or_default();
    s.t_ms.push(t);
    s.pos.push(pos);
    s.x.push(position.x);
    s.y.push(position.y);
    s.z.push(position.z);
    s.speed_kmh.push(p.speed_kmh);
    s.gas.push(p.gas);
    s.brake.push(p.brake);
    s.steer.push(p.steer_angle);
    s.gear.push(p.gear);
    s.rpm.push(p.rpm);
    s.acc_lat.push(acc.x);
    s.acc_long.push(acc.z);
    s.pressure_fl.push(pressure.front_left);
    s.pressure_fr.push(pressure.front_right);
    s.pressure_rl.push(pressure.rear_left);
    s.pressure_rr.push(pressure.rear_right);
    s.tyre_temp_fl.push(temp.front_left);
    s.tyre_temp_fr.push(temp.front_right);
    s.tyre_temp_rl.push(temp.rear_left);
    s.tyre_temp_rr.push(temp.rear_right);
    s.sector.push(g.current_sector);
    let pose = CarPose::new(p.wheel_contact.as_ref());
    b.pose_missing |= pose.is_none();
    s.heading.push(pose.map_or(0.0, |c| c.heading));
    if let Some(c) = pose {
        s.front_axle_m = c.front_axle_m;
        s.rear_axle_m = c.rear_axle_m;
        s.track_width_m = c.track_width_m;
    }
    b.conditions = lap::LapConditions {
        air_temp: p.air_temp,
        road_temp: p.road_temp,
        track_grip: g.track_grip,
        rain_intensity: g.rain_intensity,
        clock_s: g.clock_s,
        session_time_left_ms: g.session_time_left_ms,
        session: g.session,
    };
}

/// Sector boundaries (lap times at which sectors 2.. started) -> sector times.
fn sector_times(starts: &[i32], lap_time: Option<i32>, sector_count: i32) -> Vec<i32> {
    let Some(total) = lap_time else { return Vec::new() };
    if sector_count < 1 || starts.len() + 1 != sector_count as usize {
        return Vec::new();
    }
    let mut out = Vec::with_capacity(starts.len() + 1);
    let mut prev = 0;
    for &start in starts.iter().chain(std::iter::once(&total)) {
        out.push(start - prev);
        prev = start;
    }
    if out.iter().any(|&t| t <= 0) { Vec::new() } else { out }
}

/// Length of the X/Z path, m.
#[must_use]
pub fn path_length(s: &lap::LapSamples) -> f32 {
    s.x.windows(2)
        .zip(s.z.windows(2))
        .map(|(x, z)| ((x[1] - x[0]).powi(2) + (z[1] - z[0]).powi(2)).sqrt())
        .sum()
}

#[cfg(test)]
mod tests {
    use super::*;

    /// Replays a session shaped like one recorded in ACC (practice,
    /// Monza): the numbers in the tests below are from that recording.
    struct Game {
        recorder: Recorder,
        g: pb::Graphics,
        laps: Vec<RecordedLap>,
    }

    impl Game {
        fn new() -> Self {
            let mut recorder = Recorder::new(100);
            recorder.on_static(&pb::StaticInfo {
                track: "monza".into(),
                car_model: "bmw_m4_gt3".into(),
                sector_count: 3,
                ..Default::default()
            });
            let g = pb::Graphics { is_valid_lap: true, in_pit_lane: true, ..Default::default() };
            Self { recorder, g, laps: Vec::new() }
        }

        fn push(&mut self) {
            for event in self.recorder.push(&pb::Physics::default(), &self.g) {
                if let RecorderEvent::LapCompleted(lap) = event {
                    self.laps.push(*lap);
                }
            }
        }

        /// Drives to `pos`, reached at `t_ms` of the lap, in 10 ms steps.
        fn drive(&mut self, pos: f32, t_ms: i32) {
            let (p0, t0) = (self.g.normalized_car_position % 1.0, self.g.current_lap_ms);
            let n = (t_ms - t0) / 10;
            for i in 1..=n {
                self.g.normalized_car_position = p0 + (pos - p0) * i as f32 / n as f32;
                self.g.current_lap_ms = t0 + (t_ms - t0) * i / n;
                self.g.current_sector = (self.g.normalized_car_position * 3.0).min(2.0) as i32;
                self.push();
            }
        }

        /// The line: the timer restarts, then two frames later ACC counts the
        /// lap (`Some(iLastTime)`) or does not (`None`).
        fn line(&mut self, counted: Option<i32>) {
            self.g.current_lap_ms = 0;
            self.g.normalized_car_position = 1.0;
            self.g.is_valid_lap = true;
            self.g.current_sector = 0;
            self.push();
            self.g.current_lap_ms = 7;
            self.push();
            if let Some(time) = counted {
                self.g.completed_laps += 1;
                self.g.last_lap_ms = time;
            }
            self.g.normalized_car_position = 0.0;
            self.g.current_lap_ms = 20;
            self.push();
        }

        fn pit_lane(&mut self, inside: bool) {
            self.g.in_pit_lane = inside;
        }

        fn summary(&self) -> Vec<(i32, Option<i32>, LapFlags)> {
            self.laps.iter().map(|l| (l.lap_number, l.lap_time_ms, l.flags)).collect()
        }
    }

    /// At 250 km/h the position of the graphics page is a metre behind the wheels.
    #[test]
    fn axles_do_not_depend_on_the_late_position() {
        let at = |x: f32, z: f32| Some(pb::Vector3 { x, y: 0.0, z });
        let contacts = pb::WheelContacts {
            front_left: at(1001.46, -0.9),
            front_right: at(1001.46, 0.9),
            rear_left: at(998.54, -0.9),
            rear_right: at(998.54, 0.9),
        };
        let physics = pb::Physics { wheel_contact: Some(contacts), ..Default::default() };
        let graphics = pb::Graphics {
            car_position: Some(pb::Vector3 { x: 998.8, y: 0.0, z: 0.0 }),
            ..Default::default()
        };
        let mut buffer = LapBuffer::default();
        append(&mut buffer, &physics, &graphics);
        let s = &buffer.samples;
        assert!((s.front_axle_m - 1.46).abs() < 1e-3 && (s.rear_axle_m - 1.46).abs() < 1e-3, "{s:?}");
        assert!((s.track_width_m - 1.8).abs() < 1e-3 && s.heading[0].abs() < 1e-4);
    }

    const CLEAN: LapFlags =
        LapFlags { valid: true, complete: true, out_lap: false, in_lap: false, pit: false };

    /// The line after an out lap restarts the timer without counting a lap.
    #[test]
    fn uncounted_out_lap_is_separate_from_the_first_timed_lap() {
        let mut game = Game::new();
        game.g.normalized_car_position = 0.0405;
        game.drive(0.057, 32_220);
        game.pit_lane(false);
        game.drive(0.999, 150_840);
        game.line(None);
        game.drive(0.999, 113_870);
        game.line(Some(113_877));
        game.drive(0.1, 10_000);
        assert_eq!(
            game.summary(),
            vec![(0, None, LapFlags { out_lap: true, ..CLEAN }), (1, Some(113_877), CLEAN)]
        );
        // The frames after the restart belong to the next lap, or the delta at the line breaks.
        let lap = &game.laps[1];
        assert_eq!((lap.samples.t_ms[0], lap.samples.t_ms.last()), (0, Some(&113_870)));
        assert_eq!(lap.sector_ms.iter().sum::<i32>(), 113_877);
    }

    /// Track limits, back to the pits from the menu, out again: the aborted
    /// lap is dropped and the next timed lap is clean.
    #[test]
    fn return_to_the_pits_starts_an_out_lap() {
        let mut game = Game::new();
        game.pit_lane(false);
        game.drive(0.999, 113_870);
        game.line(Some(113_877));
        game.drive(0.715, 84_200);
        game.g.is_valid_lap = false;
        game.drive(0.7157, 84_300);
        game.pit_lane(true);
        game.g.normalized_car_position = 0.0405;
        game.g.current_lap_ms = 93_102;
        game.push();
        game.drive(0.057, 113_095);
        game.pit_lane(false);
        game.drive(0.999, 229_020);
        game.line(None);
        game.drive(0.999, 113_240);
        game.line(Some(113_245));
        game.drive(0.1, 10_000);
        let out = LapFlags { valid: false, complete: false, out_lap: true, ..CLEAN };
        assert_eq!(
            game.summary(),
            vec![(1, Some(113_877), CLEAN), (1, None, out), (2, Some(113_245), CLEAN)]
        );
    }

    /// An invalid lap that ends in the pit lane, then a stop in the box,
    /// which is after the line at Monza.
    #[test]
    fn in_lap_and_pit_stop() {
        let mut game = Game::new();
        game.pit_lane(false);
        game.drive(0.507, 62_390);
        game.g.is_valid_lap = false;
        game.drive(0.985, 142_120);
        game.pit_lane(true);
        game.drive(0.9999, 148_130);
        game.line(Some(148_140));
        game.drive(0.0405, 49_930);
        game.g.in_pit = true;
        game.drive(0.0405, 83_890);
        game.g.in_pit = false;
        game.drive(0.057, 98_110);
        game.pit_lane(false);
        game.drive(0.999, 220_000);
        game.line(Some(220_010));
        game.drive(0.1, 10_000);
        assert_eq!(
            game.summary(),
            vec![
                (1, Some(148_140), LapFlags { valid: false, in_lap: true, ..CLEAN }),
                (2, Some(220_010), LapFlags { out_lap: true, pit: true, ..CLEAN }),
            ]
        );
    }

    /// Two laps with the same time: `iLastTime` does not change.
    #[test]
    fn repeated_lap_time() {
        let mut game = Game::new();
        game.pit_lane(false);
        for _ in 0..2 {
            game.drive(0.999, 113_870);
            game.line(Some(113_877));
        }
        game.drive(0.1, 10_000);
        assert_eq!(game.summary(), vec![(1, Some(113_877), CLEAN), (2, Some(113_877), CLEAN)]);
    }

    #[test]
    fn sector_times_from_boundaries() {
        assert_eq!(sector_times(&[30_000, 65_000], Some(100_000), 3), vec![30_000, 35_000, 35_000]);
        assert_eq!(sector_times(&[30_000], Some(100_000), 3), Vec::<i32>::new(), "a sector missed");
        assert_eq!(sector_times(&[30_000, 65_000], None, 3), Vec::<i32>::new());
    }
}
