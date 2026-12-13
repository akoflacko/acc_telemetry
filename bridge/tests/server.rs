//! WebSocket server behaviour: initial frames, fan-out, heartbeat.

use std::time::Duration;

use acc_bridge::pb::{self, frame::Payload};
use acc_bridge::server::{self, Hub};
use futures_util::{SinkExt as _, StreamExt as _};
use prost::Message as _;
use tokio::net::TcpListener;
use tokio::sync::watch;
use tokio::time::timeout;
use tokio_tungstenite::tungstenite::{Bytes, Message};

type Client = tokio_tungstenite::WebSocketStream<tokio_tungstenite::MaybeTlsStream<tokio::net::TcpStream>>;

fn status(state: pb::BridgeState) -> pb::Frame {
    pb::Frame {
        payload: Some(Payload::Status(pb::BridgeStatus { state: state.into(), ..Default::default() })),
    }
}

fn physics(rpm: i32) -> pb::Frame {
    pb::Frame { payload: Some(Payload::Physics(pb::Physics { rpm, ..Default::default() })) }
}

async fn start() -> (Hub, String, watch::Sender<bool>) {
    let listener = TcpListener::bind("127.0.0.1:0").await.unwrap();
    let url = format!("ws://{}/", listener.local_addr().unwrap());
    let hub = Hub::new();
    let (stop, stop_rx) = watch::channel(false);
    tokio::spawn(server::serve(listener, hub.clone(), stop_rx));
    (hub, url, stop)
}

async fn connect(url: &str) -> Client {
    tokio_tungstenite::connect_async(url).await.unwrap().0
}

async fn next_frame(ws: &mut Client) -> pb::Frame {
    loop {
        let msg = timeout(Duration::from_secs(2), ws.next()).await.expect("timed out").unwrap().unwrap();
        if let Message::Binary(b) = msg {
            return pb::Frame::decode(b).unwrap();
        }
    }
}

async fn wait_clients(hub: &Hub, n: usize) {
    timeout(Duration::from_secs(2), async {
        while hub.clients() < n {
            tokio::time::sleep(Duration::from_millis(5)).await;
        }
    })
    .await
    .expect("clients did not connect");
}

#[tokio::test]
async fn new_client_gets_status_and_static_then_stream() {
    let (hub, url, _stop) = start().await;
    hub.publish(&status(pb::BridgeState::Live));
    let info = pb::StaticInfo { track: "monza".into(), max_rpm: 9250, ..Default::default() };
    hub.publish(&pb::Frame { payload: Some(Payload::StaticInfo(info.clone())) });
    hub.publish(&physics(1000)); // before connecting: not replayed

    let mut ws = connect(&url).await;
    assert_eq!(next_frame(&mut ws).await, status(pb::BridgeState::Live));
    assert_eq!(next_frame(&mut ws).await.payload, Some(Payload::StaticInfo(info)));
    wait_clients(&hub, 1).await;
    hub.publish(&physics(7000));
    assert_eq!(next_frame(&mut ws).await, physics(7000));
}

#[tokio::test]
async fn frames_reach_every_client() {
    let (hub, url, _stop) = start().await;
    let mut a = connect(&url).await;
    let mut b = connect(&url).await;
    wait_clients(&hub, 2).await;
    for rpm in [1, 2, 3] {
        hub.publish(&physics(rpm));
    }
    for ws in [&mut a, &mut b] {
        for rpm in [1, 2, 3] {
            assert_eq!(next_frame(ws).await, physics(rpm));
        }
    }
}

#[tokio::test]
async fn answers_ping_while_idle() {
    let (_hub, url, _stop) = start().await;
    let mut ws = connect(&url).await;
    ws.send(Message::Ping(Bytes::from_static(b"hb"))).await.unwrap();
    let msg = timeout(Duration::from_secs(2), ws.next()).await.expect("no pong").unwrap().unwrap();
    assert_eq!(msg, Message::Pong(Bytes::from_static(b"hb")));
}

#[tokio::test]
async fn shutdown_closes_clients() {
    let (_hub, url, stop) = start().await;
    let mut ws = connect(&url).await;
    tokio::time::sleep(Duration::from_millis(50)).await;
    stop.send(true).unwrap();
    let msg = timeout(Duration::from_secs(2), ws.next()).await.expect("not closed");
    assert!(matches!(msg, Some(Ok(Message::Close(_))) | None));
}
