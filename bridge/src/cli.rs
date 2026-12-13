//! Command line arguments.

use std::net::IpAddr;
use std::path::PathBuf;

use clap::Parser;

/// Streams Assetto Corsa Competizione telemetry to phones over WebSocket.
#[derive(Debug, Parser)]
#[command(version, about)]
pub struct Args {
    /// WebSocket port.
    #[arg(short, long, default_value_t = 9100)]
    pub port: u16,

    /// Address to listen on.
    #[arg(long, default_value = "0.0.0.0")]
    pub bind: IpAddr,

    /// Generate plausible telemetry instead of reading the game.
    #[arg(long)]
    pub mock: bool,

    /// Also log every frame as JSON (proto3 JSON mapping) for debugging.
    #[arg(long)]
    pub json: bool,

    /// Write the raw shared memory pages (physics.bin, graphics.bin,
    /// static.bin) into this directory once the game is live, for tests.
    #[arg(long, value_name = "DIR")]
    pub dump: Option<PathBuf>,
}
