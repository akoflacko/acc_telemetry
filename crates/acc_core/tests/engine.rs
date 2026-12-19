//! Engine end to end: mock source, phone server, status and frame channels.

use std::time::Duration;

use acc_core::pb::{self, frame::Payload};
use acc_core::{Engine, EngineConfig};
use futures_util::StreamExt as _;
use prost::Message as _;
use tokio::time::timeout;
use tokio_tungstenite::tungstenite::Message;

fn mock_config() -> EngineConfig {
    EngineConfig { bind: "127.0.0.1".parse().unwrap(), port: 0, mock: true, ..Default::default() }
}

#[tokio::test(flavor = "multi_thread", worker_threads = 2)]
async fn mock_engine_serves_phones_and_reports_status() {
    let engine = Engine::start(mock_config()).await.unwrap();
    let mut status = engine.status();
    let mut frames = engine.frames();
    let port = status.borrow().listen.port();
    assert_ne!(port, 0);

    // Live status arrives from the pump.
    timeout(Duration::from_secs(2), status.wait_for(|s| s.bridge.state() == pb::BridgeState::Live))
        .await
        .expect("never went live")
        .unwrap();
    assert!(status.borrow().bridge.mock);

    // In-process frames: physics flows.
    let physics = timeout(Duration::from_secs(2), async {
        loop {
            if let Ok(f) = frames.recv().await
                && let Some(Payload::Physics(p)) = &f.payload
            {
                return *p;
            }
        }
    })
    .await
    .unwrap();
    assert!(physics.rpm > 0);

    // A phone connects: it gets status + static first, and the count goes up.
    let (mut ws, _) = tokio_tungstenite::connect_async(format!("ws://127.0.0.1:{port}/")).await.unwrap();
    let first = loop {
        if let Message::Binary(b) = ws.next().await.unwrap().unwrap() {
            break pb::Frame::decode(b).unwrap();
        }
    };
    assert!(matches!(first.payload, Some(Payload::Status(_))));
    timeout(Duration::from_secs(2), status.wait_for(|s| s.phone_clients == 1)).await.unwrap().unwrap();

    drop(ws);
    timeout(Duration::from_secs(2), status.wait_for(|s| s.phone_clients == 0)).await.unwrap().unwrap();
    engine.stop().await;
}

#[tokio::test]
async fn busy_port_is_an_error() {
    let first = Engine::start(mock_config()).await.unwrap();
    let port = first.status().borrow().listen.port();
    let err = Engine::start(EngineConfig { port, ..mock_config() }).await.unwrap_err();
    assert!(err.to_string().contains("cannot listen"), "{err}");
    first.stop().await;
}
