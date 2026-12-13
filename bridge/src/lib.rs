//! ACC telemetry bridge: ACC shared memory -> protobuf frames -> WebSocket.
//!
//! `unsafe` is denied for the whole crate except the [`shm`] module.

pub mod cli;
pub mod convert;
pub mod net;
pub mod pb;
pub mod pump;
pub mod server;
pub mod shm;
pub mod source;
