//! Process-wide state behind the Dart API: a tokio runtime, the running
//! [`Engine`], the [`Store`] and two channels the UI streams subscribe to.
//! The channels outlive engine restarts, so Dart subscriptions stay valid.

use std::sync::{Arc, Mutex, OnceLock};

use acc_core::engine::EngineEvent;
use acc_core::pb::{self, frame::Payload};
use acc_core::store::Store;
use acc_core::{Engine, EngineConfig, EngineStatus};
use anyhow::Context as _;
use tokio::runtime::Runtime;
use tokio::sync::{broadcast, watch};
use tokio::task::JoinHandle;

use crate::api::engine::{AccStatusDto, BridgeStateDto, EngineSettings, EngineStatusDto, LiveTelemetryDto};
use crate::api::game::{DEFAULT_SHAPE, live_pose};
use crate::api::laps::LapEventDto;

const KEY_WS_PORT: &str = "ws_port";
const KEY_MOCK: &str = "mock";
const KEY_RECORD_RATE: &str = "record_rate_hz";

/// See the module docs.
#[derive(Debug)]
pub struct Host {
    runtime: Runtime,
    state: Mutex<State>,
    status: watch::Sender<EngineStatusDto>,
    live: broadcast::Sender<LiveTelemetryDto>,
    lap_events: broadcast::Sender<LapEventDto>,
}

#[derive(Debug, Default)]
struct State {
    engine: Option<Engine>,
    forwarders: Vec<JoinHandle<()>>,
    store: Option<Arc<Mutex<Store>>>,
}

static HOST: OnceLock<Host> = OnceLock::new();

/// The process-wide host.
pub fn host() -> &'static Host {
    HOST.get_or_init(Host::new)
}

/// Logs to stderr (and the debugger console); `RUST_LOG` overrides the level.
pub fn init_logging() {
    let _ = tracing_subscriber::fmt()
        .with_env_filter(
            tracing_subscriber::EnvFilter::try_from_default_env().unwrap_or_else(|_| "info".into()),
        )
        .with_target(false)
        .try_init();
}

fn stopped_status(error: Option<String>) -> EngineStatusDto {
    EngineStatusDto {
        state: BridgeStateDto::Stopped,
        acc_status: AccStatusDto::Unknown,
        mock: false,
        phone_clients: 0,
        ws_port: 0,
        local_ips: Vec::new(),
        message: String::new(),
        error,
    }
}

impl Host {
    /// A host with its own multi-threaded runtime.
    ///
    /// # Panics
    /// When the OS refuses to create the runtime threads.
    #[must_use]
    pub fn new() -> Self {
        let runtime = tokio::runtime::Builder::new_multi_thread()
            .worker_threads(2)
            .thread_name("acc-core")
            .enable_all()
            .build()
            .expect("cannot start the tokio runtime");
        Self {
            runtime,
            state: Mutex::default(),
            status: watch::channel(stopped_status(None)).0,
            live: broadcast::channel(64).0,
            lap_events: broadcast::channel(64).0,
        }
    }

    /// Runs `future` to completion on the core runtime (from a FRB worker thread).
    pub fn block_on<F: Future>(&self, future: F) -> F::Output {
        self.runtime.block_on(future)
    }

    /// The open database.
    ///
    /// # Errors
    /// When [`Host::open_store`] was not called.
    pub fn store(&self) -> anyhow::Result<Arc<Mutex<Store>>> {
        self.lock().store.clone().context("database is not open")
    }

    /// Runs `f` with the locked database.
    ///
    /// # Errors
    /// No database, or `f`'s error.
    pub fn with_store<T>(&self, f: impl FnOnce(&mut Store) -> anyhow::Result<T>) -> anyhow::Result<T> {
        let store = self.store()?;
        let mut guard = store.lock().unwrap_or_else(std::sync::PoisonError::into_inner);
        f(&mut guard)
    }

    /// A string setting.
    ///
    /// # Errors
    /// Database errors.
    pub fn setting(&self, key: &str) -> anyhow::Result<Option<String>> {
        self.with_store(|s| Ok(s.setting(key)?))
    }

    /// Sets a string setting.
    ///
    /// # Errors
    /// Database errors.
    pub fn set_setting(&self, key: &str, value: &str) -> anyhow::Result<()> {
        self.with_store(|s| Ok(s.set_setting(key, value)?))
    }

    #[must_use]
    pub fn subscribe_lap_events(&self) -> broadcast::Receiver<LapEventDto> {
        self.lap_events.subscribe()
    }

    pub fn spawn<F>(&self, future: F)
    where
        F: Future<Output = ()> + Send + 'static,
    {
        self.runtime.spawn(future);
    }

    fn lock(&self) -> std::sync::MutexGuard<'_, State> {
        // A panic while holding the lock leaves plain data behind; keep going.
        self.state.lock().unwrap_or_else(std::sync::PoisonError::into_inner)
    }

    /// Opens the database; settings are kept in memory until this is called.
    ///
    /// # Errors
    /// When the file cannot be opened or migrated.
    pub fn open_store(&self, path: &str) -> anyhow::Result<()> {
        let store = Store::open(std::path::Path::new(path)).with_context(|| format!("open {path}"))?;
        self.lock().store = Some(Arc::new(Mutex::new(store)));
        Ok(())
    }

    /// Saved settings, or defaults.
    ///
    /// # Errors
    /// Database errors.
    pub fn settings(&self) -> anyhow::Result<EngineSettings> {
        let state = self.lock();
        let mut settings = EngineSettings {
            ws_port: acc_core::engine::DEFAULT_WS_PORT,
            mock: false,
            record_rate_hz: acc_core::pump::DEFAULT_TICK_HZ,
        };
        if let Some(store) = &state.store {
            let store = store.lock().unwrap_or_else(std::sync::PoisonError::into_inner);
            if let Some(port) = store.setting(KEY_WS_PORT)?.and_then(|p| p.parse().ok()) {
                settings.ws_port = port;
            }
            if let Some(mock) = store.setting(KEY_MOCK)? {
                settings.mock = mock == "true";
            }
            if let Some(rate) = store.setting(KEY_RECORD_RATE)?.and_then(|r| r.parse().ok()) {
                settings.record_rate_hz = rate;
            }
        }
        Ok(settings)
    }

    /// Persists `settings`.
    ///
    /// # Errors
    /// No database open, or database errors.
    pub fn save_settings(&self, settings: &EngineSettings) -> anyhow::Result<()> {
        let state = self.lock();
        let store = state.store.as_ref().context("database is not open")?;
        let store = store.lock().unwrap_or_else(std::sync::PoisonError::into_inner);
        store.set_setting(KEY_WS_PORT, &settings.ws_port.to_string())?;
        store.set_setting(KEY_MOCK, if settings.mock { "true" } else { "false" })?;
        store.set_setting(KEY_RECORD_RATE, &settings.record_rate_hz.clamp(10, 500).to_string())?;
        Ok(())
    }

    /// Stops a running engine and starts a new one.
    ///
    /// # Errors
    /// When the engine cannot start; the status then carries the error.
    pub fn start(&self, settings: &EngineSettings) -> anyhow::Result<()> {
        self.stop();
        let store = self.lock().store.clone();
        let config =
            EngineConfig { port: settings.ws_port, mock: settings.mock, store, ..EngineConfig::default() };
        let engine = match self.runtime.block_on(Engine::start(config)) {
            Ok(engine) => engine,
            Err(e) => {
                self.status.send_replace(stopped_status(Some(format!("{e:#}"))));
                return Err(e);
            }
        };
        let forwarders = vec![
            self.runtime.spawn(forward_status(engine.status(), self.status.clone())),
            self.runtime.spawn(forward_live(engine.frames(), self.live.clone())),
            self.runtime.spawn(forward_lap_events(engine.events(), self.lap_events.clone())),
        ];
        let mut state = self.lock();
        state.engine = Some(engine);
        state.forwarders = forwarders;
        Ok(())
    }

    /// Stops the engine (phones are disconnected).
    pub fn stop(&self) {
        let (engine, forwarders) = {
            let mut state = self.lock();
            (state.engine.take(), std::mem::take(&mut state.forwarders))
        };
        for task in forwarders {
            task.abort();
        }
        if let Some(engine) = engine {
            self.runtime.block_on(engine.stop());
            self.status.send_replace(stopped_status(None));
        }
    }

    #[must_use]
    pub fn subscribe_status(&self) -> watch::Receiver<EngineStatusDto> {
        self.status.subscribe()
    }

    #[must_use]
    pub fn subscribe_live(&self) -> broadcast::Receiver<LiveTelemetryDto> {
        self.live.subscribe()
    }
}

impl Default for Host {
    fn default() -> Self {
        Self::new()
    }
}

async fn forward_status(mut from: watch::Receiver<EngineStatus>, to: watch::Sender<EngineStatusDto>) {
    loop {
        let dto = status_dto(&from.borrow_and_update());
        to.send_if_modified(|current| {
            let changed = *current != dto;
            *current = dto;
            changed
        });
        if from.changed().await.is_err() {
            break;
        }
    }
}

async fn forward_lap_events(mut from: broadcast::Receiver<EngineEvent>, to: broadcast::Sender<LapEventDto>) {
    loop {
        match from.recv().await {
            Ok(event) => {
                let _ = to.send(crate::api::laps::lap_event_dto(&event));
            }
            Err(broadcast::error::RecvError::Lagged(_)) => {}
            Err(broadcast::error::RecvError::Closed) => break,
        }
    }
}

/// `acc_core` status -> DTO.
#[must_use]
pub fn status_dto(s: &EngineStatus) -> EngineStatusDto {
    EngineStatusDto {
        state: match s.bridge.state() {
            pb::BridgeState::Unspecified => BridgeStateDto::Starting,
            pb::BridgeState::WaitingForGame => BridgeStateDto::WaitingForGame,
            pb::BridgeState::NotLive => BridgeStateDto::NotLive,
            pb::BridgeState::Live => BridgeStateDto::Live,
        },
        acc_status: match s.bridge.acc_status() {
            pb::AccStatus::Unspecified => AccStatusDto::Unknown,
            pb::AccStatus::Off => AccStatusDto::Off,
            pb::AccStatus::Replay => AccStatusDto::Replay,
            pb::AccStatus::Live => AccStatusDto::Live,
            pb::AccStatus::Pause => AccStatusDto::Pause,
        },
        mock: s.bridge.mock,
        phone_clients: u32::try_from(s.phone_clients).unwrap_or(u32::MAX),
        ws_port: s.listen.port(),
        local_ips: s.local_ips.iter().map(ToString::to_string).collect(),
        message: s.bridge.message.clone(),
        error: None,
    }
}

/// Combines the latest graphics and static info with every physics frame.
async fn forward_live(
    mut frames: broadcast::Receiver<Arc<pb::Frame>>,
    to: broadcast::Sender<LiveTelemetryDto>,
) {
    let mut graphics = pb::Graphics::default();
    let mut statics = pb::StaticInfo::default();
    let mut graphics_at = std::time::Instant::now();
    loop {
        let frame = match frames.recv().await {
            Ok(frame) => frame,
            Err(broadcast::error::RecvError::Lagged(_)) => continue,
            Err(broadcast::error::RecvError::Closed) => break,
        };
        match &frame.payload {
            Some(Payload::Graphics(g)) => {
                graphics = *g;
                graphics_at = std::time::Instant::now();
            }
            Some(Payload::StaticInfo(s)) => statics = s.clone(),
            Some(Payload::Physics(p)) => {
                let mut live = live_dto(p, &graphics, &statics);
                live.lap_clock_ms += graphics_at.elapsed().as_secs_f32().min(0.2) * 1000.0;
                let _ = to.send(live);
            }
            _ => {}
        }
    }
}

/// Protocol messages -> live DTO.
#[must_use]
pub fn live_dto(p: &pb::Physics, g: &pb::Graphics, s: &pb::StaticInfo) -> LiveTelemetryDto {
    let pose = live_pose(p, g);
    LiveTelemetryDto {
        x: pose.map(|c| c.0),
        z: pose.map(|c| c.1),
        heading: pose.and_then(|c| c.2),
        shape: pose.map_or(DEFAULT_SHAPE, |c| c.3),
        lap_clock_ms: g.current_lap_ms as f32,
        speed_kmh: p.speed_kmh,
        rpm: p.rpm,
        gear: p.gear,
        gas: p.gas,
        brake: p.brake,
        fuel: p.fuel,
        max_rpm: s.max_rpm,
        track: s.track.clone(),
        car_model: s.car_model.clone(),
        current_lap_ms: g.current_lap_ms,
        last_lap_ms: g.last_lap_ms,
        best_lap_ms: g.best_lap_ms,
        delta_ms: g.delta_lap_ms,
        position: g.position,
        completed_laps: g.completed_laps,
    }
}

#[cfg(test)]
mod tests {
    use std::time::Duration;

    use super::*;

    fn wait_for(
        rx: &mut watch::Receiver<EngineStatusDto>,
        host: &Host,
        f: impl Fn(&EngineStatusDto) -> bool,
    ) {
        host.runtime.block_on(async {
            tokio::time::timeout(Duration::from_secs(3), rx.wait_for(|s| f(s))).await.unwrap().unwrap();
        });
    }

    #[test]
    fn mock_engine_lifecycle_settings_and_streams() {
        let host = Host::new();
        let dir = std::env::temp_dir().join(format!("acc-host-test-{}", std::process::id()));
        std::fs::create_dir_all(&dir).unwrap();
        let db = dir.join("acc.sqlite");
        host.open_store(db.to_str().unwrap()).unwrap();
        assert_eq!(
            host.settings().unwrap(),
            EngineSettings { ws_port: 9100, mock: false, record_rate_hz: 100 }
        );
        let settings = EngineSettings { ws_port: 0, mock: true, record_rate_hz: 50 };
        host.save_settings(&settings).unwrap();
        assert_eq!(host.settings().unwrap(), settings);

        let mut status = host.subscribe_status();
        let mut live = host.subscribe_live();
        host.start(&settings).unwrap();
        wait_for(&mut status, &host, |s| s.state == BridgeStateDto::Live && s.mock && s.ws_port != 0);

        let value = host.runtime.block_on(async {
            loop {
                let v = tokio::time::timeout(Duration::from_secs(3), live.recv()).await.unwrap().unwrap();
                if !v.track.is_empty() {
                    break v;
                }
            }
        });
        assert_eq!(value.track, "monza");
        assert!(value.rpm > 0 && value.max_rpm > 0);
        assert!(value.x.is_some() && value.heading.is_some(), "{value:?}");
        assert!((value.shape.front_axle_m + value.shape.rear_axle_m - 2.8).abs() < 0.01);

        // Restart keeps the same subscriptions working.
        host.start(&settings).unwrap();
        wait_for(&mut status, &host, |s| s.state == BridgeStateDto::Live);

        host.stop();
        wait_for(&mut status, &host, |s| s.state == BridgeStateDto::Stopped);
        std::fs::remove_dir_all(&dir).ok();
    }

    #[test]
    fn start_failure_is_reported_in_status() {
        let host = Host::new();
        let blocker = std::net::TcpListener::bind("0.0.0.0:0").unwrap();
        let port = blocker.local_addr().unwrap().port();
        let err = host.start(&EngineSettings { ws_port: port, mock: true, record_rate_hz: 100 }).unwrap_err();
        assert!(format!("{err:#}").contains("cannot listen"));
        let status = host.subscribe_status().borrow().clone();
        assert_eq!(status.state, BridgeStateDto::Stopped);
        assert!(status.error.unwrap().contains("cannot listen"));
    }
}
