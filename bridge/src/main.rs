//! `acc-bridge`: command line front end of [`acc_core::Engine`].

mod cli;

use anyhow::Context as _;
use clap::Parser as _;
use tracing_subscriber::EnvFilter;

use std::sync::{Arc, Mutex};

use acc_core::store::Store;
use acc_core::{Engine, EngineConfig};
use cli::Args;

fn main() -> anyhow::Result<()> {
    let args = Args::parse();
    tracing_subscriber::fmt()
        .with_env_filter(EnvFilter::try_from_default_env().unwrap_or_else(|_| "info".into()))
        .with_target(false)
        .init();

    tokio::runtime::Builder::new_current_thread()
        .enable_all()
        .build()
        .context("cannot start the async runtime")?
        .block_on(run(args))
}

async fn run(args: Args) -> anyhow::Result<()> {
    let config = EngineConfig {
        bind: args.bind,
        port: args.port,
        mock: args.mock,
        json: args.json,
        dump_dir: args.dump.clone(),
        record_rate_hz: args.rate,
        store: match &args.db {
            Some(path) => Some(Arc::new(Mutex::new(
                Store::open(path).with_context(|| format!("open {}", path.display()))?,
            ))),
            None => None,
        },
        session_log: args.record_session.clone(),
    };
    let engine = Engine::start(config).await?;

    tracing::info!(
        "ACC bridge {} ({})",
        env!("CARGO_PKG_VERSION"),
        if args.mock { "mock data" } else { "ACC shared memory" }
    );
    let status = engine.status().borrow().clone();
    if status.local_ips.is_empty() {
        tracing::warn!("no network interface found; listening on {}", status.listen);
    }
    for ip in &status.local_ips {
        let port = status.listen.port();
        tracing::info!("connect the phone to  {ip}:{port}  (ws://{ip}:{port}/)");
    }
    if let Some(ip) = status.local_ips.first()
        && !args.no_qr
    {
        let url = format!("ws://{ip}:{}/", status.listen.port());
        println!("\nScan with the phone app to connect ({url}):\n{}", qr(&url));
    }
    if !args.mock && !cfg!(windows) {
        tracing::warn!("ACC shared memory exists only on Windows; run with --mock on this OS");
    }

    tokio::signal::ctrl_c().await.context("cannot listen for Ctrl+C")?;
    tracing::info!("shutting down");
    engine.stop().await;
    Ok(())
}

/// The URL as a QR code drawn with Unicode half blocks (two rows per line).
fn qr(text: &str) -> String {
    match qrcode::QrCode::new(text) {
        Ok(code) => code
            .render::<qrcode::render::unicode::Dense1x2>()
            .dark_color(qrcode::render::unicode::Dense1x2::Light)
            .light_color(qrcode::render::unicode::Dense1x2::Dark)
            .build(),
        Err(e) => format!("(no QR code: {e})"),
    }
}
