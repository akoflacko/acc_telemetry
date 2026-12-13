use std::path::Path;
use std::time::Duration;

use anyhow::Context as _;
use clap::Parser as _;
use tokio::net::TcpListener;
use tokio::sync::watch;
use tokio::time::{Instant, MissedTickBehavior};
use tracing_subscriber::EnvFilter;

use acc_bridge::cli::Args;
use acc_bridge::pump::{PHYSICS_HZ, Pump};
use acc_bridge::server::{self, Hub};
use acc_bridge::shm::RawPages;
use acc_bridge::source::{LiveSource, MockSource, Source};
use acc_bridge::{net, pb};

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
    let listener = TcpListener::bind((args.bind, args.port))
        .await
        .with_context(|| format!("cannot listen on {}:{}", args.bind, args.port))?;

    tracing::info!(
        "ACC bridge {} ({})",
        env!("CARGO_PKG_VERSION"),
        if args.mock { "mock data" } else { "ACC shared memory" }
    );
    let ips = net::local_ipv4();
    if ips.is_empty() {
        tracing::warn!("no network interface found; listening on {}:{}", args.bind, args.port);
    }
    for ip in &ips {
        tracing::info!("connect the phone to  {ip}:{}  (ws://{ip}:{}/)", args.port, args.port);
    }
    if !args.mock && !cfg!(windows) {
        tracing::warn!("ACC shared memory exists only on Windows; run with --mock on this OS");
    }

    let hub = Hub::new();
    let (stop_tx, stop_rx) = watch::channel(false);
    let server = tokio::spawn(server::serve(listener, hub.clone(), stop_rx));

    let source: Box<dyn Source> =
        if args.mock { Box::new(MockSource::new()) } else { Box::new(LiveSource::new()) };
    tokio::select! {
        () = poll(source, &hub, &args) => {}
        result = tokio::signal::ctrl_c() => {
            result.context("cannot listen for Ctrl+C")?;
            tracing::info!("shutting down");
        }
    }
    let _ = stop_tx.send(true);
    let _ = tokio::time::timeout(Duration::from_secs(1), server).await;
    Ok(())
}

/// Ticks the pump at 30 Hz forever.
async fn poll(source: Box<dyn Source>, hub: &Hub, args: &Args) {
    let mut pump = Pump::new(source, std::time::Instant::now(), args.dump.is_some());
    let mut interval = tokio::time::interval_at(Instant::now(), Duration::from_secs(1) / PHYSICS_HZ);
    interval.set_missed_tick_behavior(MissedTickBehavior::Skip);
    loop {
        interval.tick().await;
        let out = pump.tick(std::time::Instant::now());
        for frame in &out.frames {
            if args.json {
                log_json(frame);
            }
            hub.publish(frame);
        }
        if let (Some(pages), Some(dir)) = (out.dump, &args.dump) {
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

fn write_dump(dir: &Path, pages: &RawPages) -> anyhow::Result<()> {
    std::fs::create_dir_all(dir).with_context(|| format!("create {}", dir.display()))?;
    for (name, bytes) in
        [("physics.bin", &pages.physics), ("graphics.bin", &pages.graphics), ("static.bin", &pages.statics)]
    {
        std::fs::write(dir.join(name), bytes).with_context(|| format!("write {name}"))?;
    }
    Ok(())
}
