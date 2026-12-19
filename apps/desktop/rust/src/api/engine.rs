#![allow(clippy::missing_errors_doc)] // documented for Dart callers; errors surface as exceptions there
//! Engine control and live data for the desktop UI.
//!
//! Everything here crosses the `flutter_rust_bridge` boundary, so it is plain
//! data: no `acc_core` or protobuf types. The Dart side maps these DTOs to
//! domain models in its repositories.

use flutter_rust_bridge::frb;

use super::game::CarShapeDto;
use crate::frb_generated::StreamSink;
use crate::host;

/// User settings of the engine (persisted in `SQLite`).
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct EngineSettings {
    /// WebSocket port for phones.
    pub ws_port: u16,
    /// Simulated telemetry instead of ACC.
    pub mock: bool,
    /// Polling and lap recording rate, Hz (10..500).
    pub record_rate_hz: u32,
}

/// What the bridge is doing.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum BridgeStateDto {
    /// Engine not running.
    Stopped,
    /// Starting, no report yet.
    Starting,
    /// ACC is not running.
    WaitingForGame,
    /// ACC is running but not on track (menu, replay, pause).
    NotLive,
    /// Telemetry is flowing.
    Live,
}

/// ACC session status.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum AccStatusDto {
    Unknown,
    Off,
    Replay,
    Live,
    Pause,
}

/// Connection state shown in the UI.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct EngineStatusDto {
    pub state: BridgeStateDto,
    pub acc_status: AccStatusDto,
    pub mock: bool,
    /// Phones connected over WebSocket.
    pub phone_clients: u32,
    /// Port the phone server listens on; 0 while stopped.
    pub ws_port: u16,
    /// IPv4 addresses to type on the phone.
    pub local_ips: Vec<String>,
    /// Details from the bridge (e.g. why ACC memory cannot be opened).
    pub message: String,
    /// Why the engine could not start (e.g. port in use).
    pub error: Option<String>,
}

/// Latest live values, sent with every physics frame (30 Hz).
#[derive(Debug, Clone, PartialEq)]
pub struct LiveTelemetryDto {
    /// km/h
    pub speed_kmh: f32,
    /// rpm
    pub rpm: i32,
    /// -1 = R, 0 = N, 1.. = gear
    pub gear: i32,
    /// 0..1
    pub gas: f32,
    /// 0..1
    pub brake: f32,
    /// litres
    pub fuel: f32,
    /// rpm; 0 until static info arrived
    pub max_rpm: i32,
    pub track: String,
    pub car_model: String,
    /// ms
    pub current_lap_ms: i32,
    /// ms; 0 = none
    pub last_lap_ms: i32,
    /// ms; 0 = none
    pub best_lap_ms: i32,
    /// ms; negative = faster than best
    pub delta_ms: i32,
    pub position: i32,
    pub completed_laps: i32,
    /// The car in the world, m; `None` until the game reports it.
    pub x: Option<f32>,
    pub z: Option<f32>,
    /// Direction of the nose, rad, clockwise from east on a north-up map.
    pub heading: Option<f32>,
    pub shape: CarShapeDto,
    /// Lap time at this very frame, ms (`current_lap_ms` comes less often).
    pub lap_clock_ms: f32,
}

#[frb(init)]
pub fn init_app() {
    flutter_rust_bridge::setup_default_user_utils();
    host::init_logging();
}

/// Opens (creating and migrating) the database at `path`.
pub fn open_database(path: String) -> anyhow::Result<()> {
    host::host().open_store(&path)
}

/// Saved settings, or defaults.
pub fn load_settings() -> anyhow::Result<EngineSettings> {
    host::host().settings()
}

pub fn save_settings(settings: EngineSettings) -> anyhow::Result<()> {
    host::host().save_settings(&settings)
}

/// (Re)starts the engine with `settings`. A failure (e.g. port in use) is
/// also reported through [`engine_status_stream`].
pub fn start_engine(settings: EngineSettings) -> anyhow::Result<()> {
    host::host().start(&settings)
}

pub fn stop_engine() {
    host::host().stop();
}

/// Current status, then every change.
pub fn engine_status_stream(sink: StreamSink<EngineStatusDto>) {
    let mut status = host::host().subscribe_status();
    host::host().spawn(async move {
        loop {
            let current = status.borrow_and_update().clone();
            if sink.add(current).is_err() || status.changed().await.is_err() {
                break;
            }
        }
    });
}

/// Live values at the physics rate while the game (or mock) is live.
pub fn live_telemetry_stream(sink: StreamSink<LiveTelemetryDto>) {
    let mut live = host::host().subscribe_live();
    host::host().spawn(async move {
        loop {
            match live.recv().await {
                Ok(value) => {
                    if sink.add(value).is_err() {
                        break;
                    }
                }
                Err(tokio::sync::broadcast::error::RecvError::Lagged(_)) => {}
                Err(tokio::sync::broadcast::error::RecvError::Closed) => break,
            }
        }
    });
}
