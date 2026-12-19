//! The polling state machine: reads the source on every tick (the recording
//! rate, 100 Hz by default) and decides which frames to publish (physics at
//! 30 Hz, graphics at 10 Hz) and which samples to hand to the lap recorder. Pure and synchronous, driven by [`Pump::tick`], so it is
//! tested without timers or sockets.

use std::time::{Duration, Instant};

use crate::convert;
use crate::pb::{self, frame::Payload};
use crate::shm::RawPages;
use crate::source::Source;

/// Physics frame rate for phones.
pub const PHYSICS_HZ: u32 = 30;
/// Graphics frame rate for phones.
pub const GRAPHICS_HZ: u32 = 10;
/// Default tick (and recording) rate.
pub const DEFAULT_TICK_HZ: u32 = 100;
/// Reconnect / status repeat period while not live.
pub const RETRY_PERIOD: Duration = Duration::from_secs(1);
/// Live telemetry whose physics packet id does not move for this long is
/// treated as stale (e.g. the game exited without resetting `status`).
pub const STALL_TIMEOUT: Duration = Duration::from_secs(3);

/// What the pump wants the caller to do, besides publishing frames.
#[derive(Debug, Default)]
pub struct TickOutput {
    pub frames: Vec<pb::Frame>,
    /// Raw pages to write for `--dump` (set once, on the first live tick with
    /// a populated physics page).
    pub dump: Option<RawPages>,
    /// This tick's physics and graphics, for the lap recorder (live ticks
    /// with a populated physics page only).
    pub sample: Option<(pb::Physics, pb::Graphics)>,
}

/// Rate limiter for one frame kind.
#[derive(Debug, Clone, Copy)]
struct Schedule {
    period: Duration,
    next: Option<Instant>,
}

impl Schedule {
    fn new(hz: u32) -> Self {
        Self { period: Duration::from_secs(1) / hz, next: None }
    }

    /// Whether a frame is due at `now`. `tolerance` absorbs tick jitter (half
    /// a tick): a 30 Hz schedule driven by 33 ms ticks fires on every tick.
    fn due(&mut self, now: Instant, tolerance: Duration) -> bool {
        match self.next {
            Some(next) if now + tolerance < next => false,
            Some(next) if now < next + self.period => {
                self.next = Some(next + self.period);
                true
            }
            _ => {
                self.next = Some(now + self.period);
                true
            }
        }
    }
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
enum Link {
    /// Not connected; the next connection attempt is due at the given instant.
    Down {
        retry_at: Instant,
    },
    /// Connected, last graphics status was not LIVE.
    NotLive,
    Live,
}

/// See the module docs.
#[derive(Debug)]
pub struct Pump<S> {
    source: S,
    link: Link,
    tolerance: Duration,
    physics_schedule: Schedule,
    graphics_schedule: Schedule,
    want_dump: bool,
    acc_status: pb::AccStatus,
    last_status: Option<pb::BridgeStatus>,
    last_status_at: Option<Instant>,
    last_static: Option<pb::StaticInfo>,
    session_key: Option<(i32, i32)>,
    last_packet: Option<(i32, Instant)>,
}

impl<S: Source> Pump<S> {
    /// A pump ticked at 30 Hz (no recording).
    pub fn new(source: S, now: Instant, want_dump: bool) -> Self {
        Self::with_tick_rate(source, now, want_dump, PHYSICS_HZ)
    }

    /// A pump that will be ticked `tick_hz` times a second.
    pub fn with_tick_rate(source: S, now: Instant, want_dump: bool, tick_hz: u32) -> Self {
        Self {
            source,
            link: Link::Down { retry_at: now },
            tolerance: Duration::from_secs(1) / tick_hz.max(1) / 2,
            physics_schedule: Schedule::new(PHYSICS_HZ),
            graphics_schedule: Schedule::new(GRAPHICS_HZ),
            want_dump,
            acc_status: pb::AccStatus::Unspecified,
            last_status: None,
            last_status_at: None,
            last_static: None,
            session_key: None,
            last_packet: None,
        }
    }

    /// The source, e.g. to step a manual mock in tests.
    pub fn source_mut(&mut self) -> &mut S {
        &mut self.source
    }

    /// One tick.
    pub fn tick(&mut self, now: Instant) -> TickOutput {
        let mut out = TickOutput::default();

        if let Link::Down { retry_at } = self.link {
            if now < retry_at {
                return out;
            }
            match self.source.connect() {
                Ok(()) => {
                    tracing::info!("shared memory opened");
                    self.link = Link::NotLive;
                }
                Err(e) => {
                    tracing::debug!("shared memory not available: {e}");
                    self.acc_status = pb::AccStatus::Unspecified;
                    self.link = Link::Down { retry_at: now + RETRY_PERIOD };
                    self.status(&mut out, now, pb::BridgeState::WaitingForGame, e.to_string());
                    return out;
                }
            }
        }

        // Graphics decide whether we are live; read on every tick (they also
        // carry the lap position the recorder needs).
        let Some(raw_graphics) = self.source.graphics() else {
            self.drop_link(now);
            return out;
        };
        let graphics = convert::graphics(&raw_graphics);
        self.acc_status = graphics.status();
        if graphics.status() != pb::AccStatus::Live {
            // Menu, replay or pause: report, release the mapping and look
            // again in a second (the game may also be about to exit).
            if self.link == Link::Live {
                tracing::info!("ACC is not live ({:?})", graphics.status());
            }
            self.status(&mut out, now, pb::BridgeState::NotLive, String::new());
            self.drop_link(now);
            return out;
        }
        if self.link != Link::Live {
            tracing::info!("ACC is live");
            self.link = Link::Live;
            self.session_key = None; // force a fresh StaticInfo
            self.last_packet = None;
            self.graphics_schedule.next = None;
            self.physics_schedule.next = None;
        }
        if self.graphics_schedule.due(now, self.tolerance) {
            self.status(&mut out, now, pb::BridgeState::Live, String::new());
            self.check_static(&mut out, (graphics.session, graphics.session_index));
            out.frames.push(frame(Payload::Graphics(graphics)));
        }

        let Some(raw_physics) = self.source.physics() else {
            self.drop_link(now);
            return out;
        };
        let physics = convert::physics(&raw_physics);
        // ACC reports LIVE a few seconds before it fills the physics page; until
        // then everything but the packet id is zero: useless for a dump or a lap.
        let populated = { raw_physics.wheelsPressure }.iter().all(|&p| p > 0.0);
        if self.stalled(physics.packet_id, now) {
            tracing::warn!("telemetry stalled, reopening shared memory");
            self.status(&mut out, now, pb::BridgeState::NotLive, "telemetry stalled".into());
            self.drop_link(now);
            return out;
        }
        if self.physics_schedule.due(now, self.tolerance) {
            out.frames.push(frame(Payload::Physics(physics)));
        }
        if populated {
            out.sample = Some((physics, graphics));
            if self.want_dump {
                out.dump = self.source.raw();
                self.want_dump = out.dump.is_none();
            }
        }
        out
    }

    fn drop_link(&mut self, now: Instant) {
        self.source.disconnect();
        self.link = Link::Down { retry_at: now + RETRY_PERIOD };
    }

    fn stalled(&mut self, packet: i32, now: Instant) -> bool {
        match self.last_packet {
            Some((last, since)) if last == packet => now.duration_since(since) >= STALL_TIMEOUT,
            _ => {
                self.last_packet = Some((packet, now));
                false
            }
        }
    }

    /// Sends `StaticInfo` when its content or the session changed.
    fn check_static(&mut self, out: &mut TickOutput, key: (i32, i32)) {
        let Some(raw) = self.source.statics() else { return };
        let info = convert::static_info(&raw);
        if self.session_key != Some(key) || self.last_static.as_ref() != Some(&info) {
            tracing::info!(car = %info.car_model, track = %info.track, "session");
            self.session_key = Some(key);
            self.last_static = Some(info.clone());
            out.frames.push(frame(Payload::StaticInfo(info)));
        }
    }

    /// Emits a status frame when it changed, or repeats it every second while
    /// not live.
    fn status(&mut self, out: &mut TickOutput, now: Instant, state: pb::BridgeState, message: String) {
        let status = pb::BridgeStatus {
            state: state.into(),
            acc_status: self.acc_status.into(),
            mock: self.source.is_mock(),
            protocol_version: pb::ProtocolVersion::Current.into(),
            bridge_version: env!("CARGO_PKG_VERSION").into(),
            message,
        };
        let changed = self.last_status.as_ref() != Some(&status);
        let repeat = state != pb::BridgeState::Live
            && self.last_status_at.is_none_or(|at| now.duration_since(at) >= RETRY_PERIOD);
        if changed || repeat {
            self.last_status = Some(status.clone());
            self.last_status_at = Some(now);
            out.frames.push(frame(Payload::Status(status)));
        }
    }
}

fn frame(payload: Payload) -> pb::Frame {
    pb::Frame { payload: Some(payload) }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::shm::{Page, SPageFileGraphic, SPageFilePhysics, SPageFileStatic, ShmError};
    use crate::source::MockSource;

    /// A scripted source: availability and status are set by the test.
    #[derive(Debug, Default)]
    struct Scripted {
        available: bool,
        connected: bool,
        status: i32,
        packet: i32,
        session_index: i32,
        connects: u32,
        pressure: f32,
    }

    impl Source for Scripted {
        fn connect(&mut self) -> Result<(), ShmError> {
            self.connects += 1;
            if self.available {
                self.connected = true;
                Ok(())
            } else {
                Err(ShmError::Open { page: "Local\\acpmf_physics", reason: "not found".into() })
            }
        }
        fn disconnect(&mut self) {
            self.connected = false;
        }
        fn is_connected(&self) -> bool {
            self.connected
        }
        fn physics(&mut self) -> Option<SPageFilePhysics> {
            let mut p = SPageFilePhysics::zeroed();
            p.packetId = self.packet;
            p.gear = 2;
            p.wheelsPressure = [self.pressure; 4];
            self.connected.then_some(p)
        }
        fn graphics(&mut self) -> Option<SPageFileGraphic> {
            let mut g = SPageFileGraphic::zeroed();
            g.status = self.status;
            g.sessionIndex = self.session_index;
            self.connected.then_some(g)
        }
        fn statics(&mut self) -> Option<SPageFileStatic> {
            let mut s = SPageFileStatic::zeroed();
            s.track = convert::to_wide("spa");
            self.connected.then_some(s)
        }
        fn raw(&mut self) -> Option<RawPages> {
            let physics = self.physics()?.to_bytes();
            let graphics = self.graphics()?.to_bytes();
            let statics = self.statics()?.to_bytes();
            Some(RawPages { physics, graphics, statics })
        }
        fn is_mock(&self) -> bool {
            false
        }
    }

    fn kinds(frames: &[pb::Frame]) -> Vec<&'static str> {
        frames
            .iter()
            .map(|f| match f.payload.as_ref().unwrap() {
                Payload::Physics(_) => "physics",
                Payload::Graphics(_) => "graphics",
                Payload::StaticInfo(_) => "static",
                Payload::Status(_) => "status",
            })
            .collect()
    }

    fn status_of(frames: &[pb::Frame]) -> Vec<pb::BridgeState> {
        frames
            .iter()
            .filter_map(|f| match f.payload.as_ref() {
                Some(Payload::Status(s)) => Some(s.state()),
                _ => None,
            })
            .collect()
    }

    const TICK: Duration = Duration::from_millis(33);

    #[test]
    fn waits_for_game_and_retries_once_per_second() {
        let t0 = Instant::now();
        let mut pump = Pump::new(Scripted::default(), t0, false);
        let mut statuses = Vec::new();
        for i in 0..91 {
            statuses.extend(status_of(&pump.tick(t0 + TICK * i).frames));
        }
        // 3 s of 33 ms ticks: attempts at ~0, ~1.02 and ~2.05 s.
        assert_eq!(pump.source.connects, 3);
        assert_eq!(statuses, vec![pb::BridgeState::WaitingForGame; 3]);
    }

    #[test]
    fn goes_live_sends_static_and_rates() {
        let t0 = Instant::now();
        let src = Scripted { available: true, status: 2, ..Default::default() };
        let mut pump = Pump::new(src, t0, false);
        let first = pump.tick(t0);
        assert_eq!(kinds(&first.frames), ["status", "static", "graphics", "physics"]);
        let mut counts = (0, 0);
        for i in 1..=30 {
            pump.source.packet += 1;
            for k in kinds(&pump.tick(t0 + TICK * i).frames) {
                match k {
                    "physics" => counts.0 += 1,
                    "graphics" => counts.1 += 1,
                    other => panic!("unexpected {other}"),
                }
            }
        }
        assert_eq!(counts, (30, 10));

        // A new session re-sends StaticInfo.
        pump.source.session_index = 1;
        let mut saw_static = false;
        for i in 31..=33 {
            pump.source.packet += 1;
            saw_static |= kinds(&pump.tick(t0 + TICK * i).frames).contains(&"static");
        }
        assert!(saw_static);
    }

    #[test]
    fn not_live_reports_and_reconnects() {
        let t0 = Instant::now();
        let src = Scripted { available: true, status: 1, ..Default::default() };
        let mut pump = Pump::new(src, t0, false);
        let mut statuses = Vec::new();
        for i in 0..91 {
            let out = pump.tick(t0 + TICK * i);
            assert!(!kinds(&out.frames).contains(&"physics"));
            statuses.extend(status_of(&out.frames));
        }
        assert_eq!(statuses, vec![pb::BridgeState::NotLive; 3]);
        assert_eq!(pump.source.connects, 3);
    }

    #[test]
    fn stalled_physics_drops_link() {
        let t0 = Instant::now();
        let src = Scripted { available: true, status: 2, ..Default::default() };
        let mut pump = Pump::new(src, t0, false);
        let mut statuses = Vec::new();
        for i in 0..120 {
            statuses.extend(status_of(&pump.tick(t0 + TICK * i).frames));
        }
        assert_eq!(statuses.first(), Some(&pb::BridgeState::Live));
        assert!(statuses.contains(&pb::BridgeState::NotLive));
    }

    #[test]
    fn dump_waits_for_populated_physics() {
        let t0 = Instant::now();
        let src = Scripted { available: true, status: 2, ..Default::default() };
        let mut pump = Pump::new(src, t0, true);
        for i in 0..10 {
            pump.source.packet += 1;
            assert!(pump.tick(t0 + TICK * i).dump.is_none(), "physics page is still empty");
        }
        pump.source.pressure = 25.5;
        assert!(pump.tick(t0 + TICK * 10).dump.is_some());
        assert!(pump.tick(t0 + TICK * 11).dump.is_none(), "dumped once");
    }

    #[test]
    fn mock_streams_live_frames() {
        let t0 = Instant::now();
        let mut pump = Pump::new(MockSource::manual(), t0, true);
        let out = pump.tick(t0);
        assert_eq!(kinds(&out.frames), ["status", "static", "graphics", "physics"]);
        assert!(out.dump.is_some());
        let Some(Payload::Status(s)) = &out.frames[0].payload else { unreachable!() };
        assert!(s.mock);
        assert_eq!(s.acc_status(), pb::AccStatus::Live);
        let mut physics = 0;
        for i in 1..100 {
            pump.source_mut().step(TICK);
            let out = pump.tick(t0 + TICK * i);
            assert!(out.dump.is_none());
            assert!(out.sample.is_some(), "every live tick yields a sample");
            physics += usize::from(kinds(&out.frames).contains(&"physics"));
        }
        // 33 ms ticks are 30.3 Hz: the 30 Hz schedule skips one now and then.
        assert!((96..=99).contains(&physics), "{physics}");
    }

    #[test]
    fn hundred_hz_ticks_give_30_hz_physics_and_10_hz_graphics() {
        let t0 = Instant::now();
        let mut pump = Pump::with_tick_rate(MockSource::manual(), t0, false, 100);
        let (mut physics, mut graphics, mut samples) = (0, 0, 0);
        for i in 0..1000 {
            pump.source_mut().step(Duration::from_millis(10));
            let out = pump.tick(t0 + Duration::from_millis(10) * i);
            physics += kinds(&out.frames).iter().filter(|k| **k == "physics").count();
            graphics += kinds(&out.frames).iter().filter(|k| **k == "graphics").count();
            samples += usize::from(out.sample.is_some());
        }
        assert_eq!(samples, 1000);
        assert!((299..=301).contains(&physics), "{physics}");
        assert!((99..=101).contains(&graphics), "{graphics}");
    }
}
