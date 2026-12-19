//! The engine: the one place that wires a telemetry [`Source`], the polling
//! [`Pump`] and the phone [`server`] together. Used by the CLI bridge and by
//! the desktop app (through `flutter_rust_bridge`).
//!
//! [`Engine::start`] binds the WebSocket port, spawns the server and the
//! polling loop on the current tokio runtime and returns a handle that exposes
//! the state as `watch`/`broadcast` channels:
//! * [`Engine::status`]: bridge state, ACC status, connected phones, port;
//! * [`Engine::frames`]: every frame the pump produces (the same ones phones get);
//! * [`Engine::events`]: recorder events (session started, lap saved).
//!
//! The polling loop ticks at the recording rate (100 Hz by default). Every
//! live tick feeds the lap [`Recorder`]; finished laps are written to the
//! [`Store`] by a writer thread so that database work never delays polling.

use std::net::{IpAddr, Ipv4Addr, SocketAddr};
use std::path::{Path, PathBuf};
use std::sync::{Arc, Mutex, mpsc};
use std::time::Duration;

use anyhow::Context as _;
use tokio::net::TcpListener;
use tokio::sync::{broadcast, watch};
use tokio::task::JoinHandle;

use crate::pb::{self, frame::Payload};
use crate::pump::{DEFAULT_TICK_HZ, Pump};
use crate::recorder::{LapFlags, Recorder, RecorderEvent};
use crate::server::{self, Hub};
use crate::session_log::SessionLogWriter;
use crate::shm::RawPages;
use crate::source::{LiveSource, MockSource, Source};
use crate::store::{SessionSource, Store};

/// Default WebSocket port for phones.
pub const DEFAULT_WS_PORT: u16 = 9100;

/// How the engine runs.
#[derive(Debug, Clone)]
pub struct EngineConfig {
    /// Address the phone WebSocket server listens on.
    pub bind: IpAddr,
    /// Phone WebSocket port; 0 picks a free port.
    pub port: u16,
    /// Simulated telemetry instead of the game.
    pub mock: bool,
    /// Log every frame as proto3 JSON.
    pub json: bool,
    /// Write raw shared memory pages here once the game is live.
    pub dump_dir: Option<PathBuf>,
    /// Polling and recording rate, Hz.
    pub record_rate_hz: u32,
    /// Where finished laps are saved; `None` disables lap recording.
    pub store: Option<Arc<Mutex<Store>>>,
    /// Log every live sample to this session log file.
    pub session_log: Option<PathBuf>,
}

impl Default for EngineConfig {
    fn default() -> Self {
        Self {
            bind: IpAddr::V4(Ipv4Addr::UNSPECIFIED),
            port: DEFAULT_WS_PORT,
            mock: false,
            json: false,
            dump_dir: None,
            record_rate_hz: DEFAULT_TICK_HZ,
            store: None,
            session_log: None,
        }
    }
}

/// Recording events for the UI.
#[derive(Debug, Clone, PartialEq)]
pub enum EngineEvent {
    /// A new session started (track, car, session type or index changed).
    SessionStarted { session_id: i64, track: String, car_model: String },
    /// A lap was saved.
    LapSaved { lap_id: i64, lap_number: i32, lap_time_ms: Option<i32>, flags: LapFlags, is_best: bool },
    /// Saving failed.
    StoreError(String),
}

/// Everything a UI needs to show the connection state.
#[derive(Debug, Clone, PartialEq)]
pub struct EngineStatus {
    /// Last status the pump reported (ACC running / live, mock, message).
    pub bridge: pb::BridgeStatus,
    /// Number of phones connected over WebSocket.
    pub phone_clients: usize,
    /// Address the phone server listens on.
    pub listen: SocketAddr,
    /// Non-loopback IPv4 addresses to type on the phone.
    pub local_ips: Vec<IpAddr>,
}

/// A running engine. Dropping it without [`Engine::stop`] aborts its tasks.
#[derive(Debug)]
pub struct Engine {
    status: watch::Receiver<EngineStatus>,
    frames: broadcast::Sender<Arc<pb::Frame>>,
    events: broadcast::Sender<EngineEvent>,
    stop: watch::Sender<bool>,
    tasks: Vec<JoinHandle<()>>,
}

/// Capacity of the in-process frame fan-out (about 4 s of physics).
const FRAME_CAPACITY: usize = 128;

impl Engine {
    /// Binds the phone server and starts polling.
    ///
    /// # Errors
    /// When the WebSocket port cannot be bound (e.g. already in use).
    pub async fn start(config: EngineConfig) -> anyhow::Result<Self> {
        let listener = TcpListener::bind((config.bind, config.port))
            .await
            .with_context(|| format!("cannot listen on {}:{}", config.bind, config.port))?;
        let listen = listener.local_addr()?;
        let source: Box<dyn Source> =
            if config.mock { Box::new(MockSource::new()) } else { Box::new(LiveSource::new()) };
        Ok(Self::with_listener(listener, listen, source, config))
    }

    /// Starts with an already bound listener and a custom source (tests).
    #[must_use]
    pub fn with_listener(
        listener: TcpListener,
        listen: SocketAddr,
        source: Box<dyn Source>,
        config: EngineConfig,
    ) -> Self {
        let hub = Hub::new();
        let (stop, stop_rx) = watch::channel(false);
        let (frames, _) = broadcast::channel(FRAME_CAPACITY);
        let (events, _) = broadcast::channel(64);
        let initial = EngineStatus {
            bridge: pb::BridgeStatus {
                state: pb::BridgeState::Unspecified.into(),
                mock: source.is_mock(),
                protocol_version: pb::ProtocolVersion::Current.into(),
                bridge_version: env!("CARGO_PKG_VERSION").into(),
                ..Default::default()
            },
            phone_clients: 0,
            listen,
            local_ips: crate::net::local_ipv4(),
        };
        let (status_tx, status) = watch::channel(initial);

        let server = tokio::spawn(server::serve(listener, hub.clone(), stop_rx.clone()));
        let clients = tokio::spawn(track_clients(hub.client_count(), status_tx.clone(), stop_rx.clone()));
        let poller =
            tokio::spawn(poll(source, hub, frames.clone(), events.clone(), status_tx, config, stop_rx));
        Self { status, frames, events, stop, tasks: vec![server, clients, poller] }
    }

    /// Status changes; the current value is available right away.
    #[must_use]
    pub fn status(&self) -> watch::Receiver<EngineStatus> {
        self.status.clone()
    }

    /// Every published frame. Slow receivers skip frames (`Lagged`).
    #[must_use]
    pub fn frames(&self) -> broadcast::Receiver<Arc<pb::Frame>> {
        self.frames.subscribe()
    }

    /// Recorder events.
    #[must_use]
    pub fn events(&self) -> broadcast::Receiver<EngineEvent> {
        self.events.subscribe()
    }

    /// Stops polling, closes phone connections and waits (≤ 1 s) for the tasks.
    pub async fn stop(mut self) {
        let _ = self.stop.send(true);
        for task in self.tasks.drain(..) {
            let _ = tokio::time::timeout(Duration::from_secs(1), task).await;
        }
    }
}

impl Drop for Engine {
    fn drop(&mut self) {
        let _ = self.stop.send(true);
        for task in &self.tasks {
            task.abort();
        }
    }
}

async fn track_clients(
    mut count: watch::Receiver<usize>,
    status: watch::Sender<EngineStatus>,
    mut stop: watch::Receiver<bool>,
) {
    loop {
        let n = *count.borrow_and_update();
        status.send_if_modified(|s| std::mem::replace(&mut s.phone_clients, n) != n);
        tokio::select! {
            changed = count.changed() => if changed.is_err() { break },
            _ = stop.wait_for(|s| *s) => break,
        }
    }
}

/// Ticks `rate` times a second from its own thread; a tick not taken in time
/// is skipped. tokio timers are no good here: on Windows they follow the
/// 15.6 ms system clock, which caps the rate at 64 Hz, while
/// [`std::thread::sleep`] uses a high-resolution timer.
fn ticker(rate: u32) -> tokio::sync::mpsc::Receiver<()> {
    let (tx, rx) = tokio::sync::mpsc::channel(1);
    std::thread::Builder::new()
        .name("acc-ticker".into())
        .spawn(move || {
            let period = Duration::from_secs(1) / rate;
            let mut next = std::time::Instant::now();
            while !matches!(tx.try_send(()), Err(tokio::sync::mpsc::error::TrySendError::Closed(()))) {
                next += period;
                let now = std::time::Instant::now();
                match next.checked_duration_since(now) {
                    Some(wait) => std::thread::sleep(wait),
                    None => next = now, // fell behind: skip the missed ticks
                }
            }
        })
        .expect("cannot spawn the ticker thread");
    rx
}

/// Ticks the pump at the recording rate until stopped.
async fn poll(
    source: Box<dyn Source>,
    hub: Hub,
    frames: broadcast::Sender<Arc<pb::Frame>>,
    events: broadcast::Sender<EngineEvent>,
    status: watch::Sender<EngineStatus>,
    config: EngineConfig,
    mut stop: watch::Receiver<bool>,
) {
    let rate = config.record_rate_hz.clamp(10, 500);
    let session_source = if source.is_mock() { SessionSource::Mock } else { SessionSource::Live };
    let mut pump = Pump::with_tick_rate(source, std::time::Instant::now(), config.dump_dir.is_some(), rate);
    let mut recorder = Recorder::new(rate);
    let writer = config.store.clone().map(|store| LapWriter::spawn(store, session_source, events));
    let mut log = config.session_log.as_deref().and_then(|path| match SessionLogWriter::create(path) {
        Ok(log) => {
            tracing::info!("recording the session to {}", path.display());
            Some(log)
        }
        Err(e) => {
            tracing::error!("cannot create {}: {e}", path.display());
            None
        }
    });
    let mut ticks = ticker(rate);
    loop {
        tokio::select! {
            tick = ticks.recv() => if tick.is_none() { break },
            _ = stop.wait_for(|s| *s) => break,
        }
        let out = pump.tick(std::time::Instant::now());
        for frame in &out.frames {
            if let Some(Payload::StaticInfo(s)) = &frame.payload {
                recorder.on_static(s);
                if let Some(log) = &mut log {
                    log_io(log.statics(s));
                }
            }
        }
        if let Some((p, g)) = &out.sample {
            if let Some(log) = &mut log {
                log_io(log.sample(p, g));
            }
            if let Some(writer) = &writer {
                for event in recorder.push(p, g) {
                    writer.send(event);
                }
            }
        }
        for frame in out.frames {
            if config.json {
                log_json(&frame);
            }
            hub.publish(&frame);
            if let Some(Payload::Status(s)) = &frame.payload {
                let s = s.clone();
                status.send_if_modified(|st| {
                    let changed = st.bridge != s;
                    st.bridge = s;
                    changed
                });
            }
            let _ = frames.send(Arc::new(frame));
        }
        if let (Some(pages), Some(dir)) = (out.dump, &config.dump_dir) {
            match write_dump(dir, &pages) {
                Ok(()) => tracing::info!("shared memory dumped to {}", dir.display()),
                Err(e) => tracing::error!("dump failed: {e:#}"),
            }
        }
    }
    if let Some(writer) = &writer {
        for event in recorder.flush() {
            writer.send(event);
        }
    }
    if let Some(log) = &mut log {
        log_io(log.flush());
    }
}

fn log_io(result: std::io::Result<()>) {
    if let Err(e) = result {
        tracing::warn!("session log: {e}");
    }
}

/// Saves recorder events on its own thread, in order.
struct LapWriter {
    tx: mpsc::Sender<RecorderEvent>,
}

impl LapWriter {
    fn spawn(
        store: Arc<Mutex<Store>>,
        source: SessionSource,
        events: broadcast::Sender<EngineEvent>,
    ) -> Self {
        let (tx, rx) = mpsc::channel::<RecorderEvent>();
        std::thread::Builder::new()
            .name("acc-lap-writer".into())
            .spawn(move || {
                let mut session: Option<i64> = None;
                for event in rx {
                    let mut store = store.lock().unwrap_or_else(std::sync::PoisonError::into_inner);
                    let result = match event {
                        RecorderEvent::SessionStarted(meta) => store.insert_session(&meta, source).map(|id| {
                            session = Some(id);
                            tracing::info!(track = %meta.track, car = %meta.car_model, "session {id} started");
                            EngineEvent::SessionStarted { session_id: id, track: meta.track, car_model: meta.car_model }
                        }),
                        RecorderEvent::LapCompleted(lap) => {
                            let Some(session_id) = session else { continue };
                            store.insert_lap(session_id, &lap).and_then(|id| {
                                let is_best = store.lap(id)?.is_some_and(|l| l.is_best);
                                tracing::info!(
                                    lap = lap.lap_number,
                                    time_ms = ?lap.lap_time_ms,
                                    clean = lap.flags.is_clean(),
                                    is_best,
                                    "lap saved"
                                );
                                Ok(EngineEvent::LapSaved {
                                    lap_id: id,
                                    lap_number: lap.lap_number,
                                    lap_time_ms: lap.lap_time_ms,
                                    flags: lap.flags,
                                    is_best,
                                })
                            })
                        }
                    };
                    let event = result.unwrap_or_else(|e| {
                        tracing::error!("cannot save: {e}");
                        EngineEvent::StoreError(e.to_string())
                    });
                    let _ = events.send(event);
                }
            })
            .expect("cannot spawn the lap writer thread");
        Self { tx }
    }

    fn send(&self, event: RecorderEvent) {
        let _ = self.tx.send(event);
    }
}

fn log_json(frame: &pb::Frame) {
    match serde_json::to_string(frame) {
        Ok(json) => tracing::info!(target: "frame", "{json}"),
        Err(e) => tracing::warn!("cannot render frame as JSON: {e}"),
    }
}

/// Writes `physics.bin`, `graphics.bin` and `static.bin` into `dir`.
///
/// # Errors
/// File system errors.
pub fn write_dump(dir: &Path, pages: &RawPages) -> anyhow::Result<()> {
    std::fs::create_dir_all(dir).with_context(|| format!("create {}", dir.display()))?;
    for (name, bytes) in
        [("physics.bin", &pages.physics), ("graphics.bin", &pages.graphics), ("static.bin", &pages.statics)]
    {
        std::fs::write(dir.join(name), bytes).with_context(|| format!("write {name}"))?;
    }
    Ok(())
}

#[cfg(test)]
mod tests {
    use super::*;

    /// tokio timers gave 64 Hz on Windows.
    #[tokio::test]
    async fn ticker_keeps_the_recording_rate() {
        let mut ticks = ticker(100);
        let start = std::time::Instant::now();
        for _ in 0..100 {
            ticks.recv().await.unwrap();
        }
        let elapsed = start.elapsed();
        assert!((Duration::from_millis(950)..Duration::from_millis(1300)).contains(&elapsed), "{elapsed:?}");
    }
}
