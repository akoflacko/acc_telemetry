//! Rust side of the ACC desktop app.
//!
//! * [`api`]: the functions and DTOs exposed to Dart by `flutter_rust_bridge`
//!   (only plain data crosses the boundary);
//! * [`host`]: the state behind them (tokio runtime, engine, store), plain
//!   Rust and tested without Dart.

pub mod api;
// Generated FFI glue: the only `unsafe` outside `acc_core::shm`, and not hand-written.
#[allow(unsafe_code, clippy::all, clippy::pedantic)]
mod frb_generated;
pub mod host;
