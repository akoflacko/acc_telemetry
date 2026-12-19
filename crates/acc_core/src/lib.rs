//! ACC telemetry core: ACC shared memory -> protobuf frames -> WebSocket,
//! plus storage (and, in later stages, recording, analysis and AI).
//!
//! `unsafe` is denied for the whole crate except the [`shm`] module.

pub mod acclap;
pub mod ai;
pub mod analysis;
pub mod convert;
pub mod engine;
pub mod net;
pub mod pb;
pub mod pump;
pub mod recorder;
pub mod reports;
pub mod server;
pub mod session_log;
pub mod shm;
pub mod source;
pub mod store;
pub mod track_edges;

pub use engine::{Engine, EngineConfig, EngineStatus};
