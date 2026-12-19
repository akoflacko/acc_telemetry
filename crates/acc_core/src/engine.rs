//! The engine: the one place that wires a telemetry [`Source`], the polling
//! [`Pump`] and the phone [`server`] together. Used by the CLI bridge and by
//! the desktop app (through `flutter_rust_bridge`).
//!
//! [`Engine::start`] binds the WebSocket port, spawns the server and the
//! polling loop on the current tokio runtime and returns a handle that exposes
//! the state as `watch`/`broadcast` channels:
//! * [`Engine::status`]: bridge state, ACC status, connected phones, port;
//! * [`Engine::frames`]: every frame the pump produces (the same ones phones get).

use std::net::{IpAddr, Ipv4Addr, SocketAddr};
use std::path::{Path, PathBuf};
use std::sync::Arc;
use std::time::Duration;

use anyhow::Context as _;
use tokio::net::TcpListener;
use tokio::sync::{broadcast, watch};
use tokio::task::JoinHandle;
use tokio::time::{Instant, MissedTickBehavior};

use crate::pb::{self, frame::Payload};
use crate::pump::{PHYSICS_HZ, Pump};
use crate::server::{self, Hub};
use crate::shm::RawPages;
use crate::source::{LiveSource, MockSource, Source};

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
}

impl Default for EngineConfig {
    fn default() -> Self {
        Self {
            bind: IpAddr::V4(Ipv4Addr::UNSPECIFIED),
            port: DEFAULT_WS_PORT,
            mock: false,
            json: false,
            dump_dir: None,
        }
    }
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
        let poller = tokio::spawn(poll(source, hub, frames.clone(), status_tx, config, stop_rx));
        Self { status, frames, stop, tasks: vec![server, clients, poller] }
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

/// Ticks the pump at 30 Hz until stopped.
async fn poll(
    source: Box<dyn Source>,
    hub: Hub,
    frames: broadcast::Sender<Arc<pb::Frame>>,
    status: watch::Sender<EngineStatus>,
    config: EngineConfig,
    mut stop: watch::Receiver<bool>,
) {
    let mut pump = Pump::new(source, std::time::Instant::now(), config.dump_dir.is_some());
    let mut interval = tokio::time::interval_at(Instant::now(), Duration::from_secs(1) / PHYSICS_HZ);
    interval.set_missed_tick_behavior(MissedTickBehavior::Skip);
    loop {
        tokio::select! {
            _ = interval.tick() => {}
            _ = stop.wait_for(|s| *s) => break,
        }
        let out = pump.tick(std::time::Instant::now());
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
