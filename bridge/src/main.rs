//! `acc-bridge`: command line front end of [`acc_core::Engine`].

mod cli;

use anyhow::Context as _;
use clap::Parser as _;
use tracing_subscriber::EnvFilter;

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
    if !args.mock && !cfg!(windows) {
        tracing::warn!("ACC shared memory exists only on Windows; run with --mock on this OS");
    }

    tokio::signal::ctrl_c().await.context("cannot listen for Ctrl+C")?;
    tracing::info!("shutting down");
    engine.stop().await;
    Ok(())
}
