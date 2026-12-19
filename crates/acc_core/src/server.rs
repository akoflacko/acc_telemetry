//! WebSocket server: one binary message per encoded [`pb::Frame`].
//!
//! Frames are fanned out to every client through a `broadcast` channel. The
//! latest `BridgeStatus` and `StaticInfo` are kept in `watch` channels and sent
//! to every client right after the handshake. A slow client that falls behind
//! skips frames (telemetry is latest-wins) instead of slowing others down.

use std::net::SocketAddr;

use bytes::Bytes;
use futures_util::{SinkExt as _, StreamExt as _};
use prost::Message as _;
use tokio::net::{TcpListener, TcpStream};
use tokio::sync::{broadcast, watch};
use tokio_tungstenite::tungstenite::Message;

use crate::pb::{self, frame::Payload};

/// Capacity of the frame fan-out (about 3 s of physics).
const CHANNEL_CAPACITY: usize = 128;

/// Shared state between the pump and the client tasks.
#[derive(Debug, Clone)]
pub struct Hub {
    frames: broadcast::Sender<Bytes>,
    status: watch::Sender<Option<Bytes>>,
    statics: watch::Sender<Option<Bytes>>,
    /// Number of connected WebSocket clients (phones).
    clients: watch::Sender<usize>,
}

impl Default for Hub {
    fn default() -> Self {
        Self::new()
    }
}

impl Hub {
    #[must_use]
    pub fn new() -> Self {
        Self {
            frames: broadcast::channel(CHANNEL_CAPACITY).0,
            status: watch::channel(None).0,
            statics: watch::channel(None).0,
            clients: watch::channel(0).0,
        }
    }

    /// Encodes and publishes a frame to every connected client.
    pub fn publish(&self, frame: &pb::Frame) {
        let bytes = Bytes::from(frame.encode_to_vec());
        match frame.payload {
            Some(Payload::Status(_)) => {
                self.status.send_replace(Some(bytes.clone()));
            }
            Some(Payload::StaticInfo(_)) => {
                self.statics.send_replace(Some(bytes.clone()));
            }
            _ => {}
        }
        // An error only means that nobody is connected.
        let _ = self.frames.send(bytes);
    }

    /// Number of connected clients.
    #[must_use]
    pub fn clients(&self) -> usize {
        *self.clients.borrow()
    }

    /// Changes of [`Hub::clients`].
    #[must_use]
    pub fn client_count(&self) -> watch::Receiver<usize> {
        self.clients.subscribe()
    }
}

/// Counts a connected client for as long as it lives.
struct ClientGuard(watch::Sender<usize>);

impl ClientGuard {
    fn new(clients: &watch::Sender<usize>) -> Self {
        clients.send_modify(|n| *n += 1);
        Self(clients.clone())
    }
}

impl Drop for ClientGuard {
    fn drop(&mut self) {
        self.0.send_modify(|n| *n = n.saturating_sub(1));
    }
}

/// Accepts clients until `shutdown` flips to `true`.
pub async fn serve(listener: TcpListener, hub: Hub, mut shutdown: watch::Receiver<bool>) {
    loop {
        tokio::select! {
            accepted = listener.accept() => match accepted {
                Ok((stream, addr)) => {
                    let hub = hub.clone();
                    let shutdown = shutdown.clone();
                    tokio::spawn(async move {
                        match client(stream, addr, hub, shutdown).await {
                            Ok(()) => tracing::info!(%addr, "client disconnected"),
                            Err(e) => tracing::info!(%addr, "client dropped: {e}"),
                        }
                    });
                }
                Err(e) => tracing::warn!("accept failed: {e}"),
            },
            () = stopped(&mut shutdown) => break,
        }
    }
}

async fn client(
    stream: TcpStream,
    addr: SocketAddr,
    hub: Hub,
    mut shutdown: watch::Receiver<bool>,
) -> Result<(), tokio_tungstenite::tungstenite::Error> {
    let _ = stream.set_nodelay(true);
    let ws = tokio_tungstenite::accept_async(stream).await?;
    let (mut sink, mut incoming) = ws.split();
    // Subscribe before reading the snapshots so nothing published in between is lost.
    let mut frames = hub.frames.subscribe();
    let _guard = ClientGuard::new(&hub.clients);
    tracing::info!(%addr, clients = hub.clients(), "client connected");

    let initial: Vec<Bytes> =
        [hub.status.borrow().clone(), hub.statics.borrow().clone()].into_iter().flatten().collect();
    for bytes in initial {
        sink.send(Message::Binary(bytes)).await?;
    }

    loop {
        tokio::select! {
            frame = frames.recv() => match frame {
                Ok(bytes) => sink.send(Message::Binary(bytes)).await?,
                Err(broadcast::error::RecvError::Lagged(n)) => {
                    tracing::debug!(%addr, "client lagging, skipped {n} frames");
                }
                Err(broadcast::error::RecvError::Closed) => break,
            },
            message = incoming.next() => match message {
                // tungstenite queues the Pong itself; flush so it leaves now
                // even when no telemetry is flowing (heartbeat).
                Some(Ok(Message::Ping(_))) => sink.flush().await?,
                Some(Ok(Message::Close(_))) | None => break,
                Some(Ok(_)) => {}
                Some(Err(e)) => return Err(e),
            },
            () = stopped(&mut shutdown) => {
                let _ = sink.send(Message::Close(None)).await;
                break;
            }
        }
    }
    Ok(())
}

/// Resolves once shutdown was requested (or the sender is gone).
async fn stopped(shutdown: &mut watch::Receiver<bool>) {
    // Drop the `Ref` guard here: it must not live across the caller's awaits.
    let _ = shutdown.wait_for(|stop| *stop).await.map(|_| ());
}
