//! Session logs: every live sample of a session, for tests and offline
//! analysis. Written by `acc-bridge --record-session FILE`.
//!
//! Format: a zstd stream of length-delimited protobuf [`pb::Frame`]s: a
//! `StaticInfo` frame whenever the session info changes, then one `Physics`
//! frame followed by one `Graphics` frame per sample.

use std::fs::File;
use std::io::{BufReader, BufWriter, Read, Write};
use std::path::Path;

use prost::Message as _;

use crate::pb::{self, frame::Payload};

/// One entry of a session log.
#[derive(Debug, Clone, PartialEq)]
pub enum LogEntry {
    Static(pb::StaticInfo),
    Sample(pb::Physics, pb::Graphics),
}

/// Writes a session log.
pub struct SessionLogWriter {
    out: zstd::stream::AutoFinishEncoder<'static, BufWriter<File>>,
    last_static: Option<pb::StaticInfo>,
}

impl std::fmt::Debug for SessionLogWriter {
    fn fmt(&self, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        f.debug_struct("SessionLogWriter").finish_non_exhaustive()
    }
}

impl SessionLogWriter {
    /// Creates (truncates) `path`.
    ///
    /// # Errors
    /// I/O errors.
    pub fn create(path: &Path) -> std::io::Result<Self> {
        let file = BufWriter::new(File::create(path)?);
        Ok(Self { out: zstd::Encoder::new(file, 9)?.auto_finish(), last_static: None })
    }

    fn frame(&mut self, payload: Payload) -> std::io::Result<()> {
        let frame = pb::Frame { payload: Some(payload) };
        self.out.write_all(&frame.encode_length_delimited_to_vec())
    }

    /// Records the session info (only when it changed).
    ///
    /// # Errors
    /// I/O errors.
    pub fn statics(&mut self, s: &pb::StaticInfo) -> std::io::Result<()> {
        if self.last_static.as_ref() == Some(s) {
            return Ok(());
        }
        self.last_static = Some(s.clone());
        self.frame(Payload::StaticInfo(s.clone()))
    }

    /// Records one sample.
    ///
    /// # Errors
    /// I/O errors.
    pub fn sample(&mut self, p: &pb::Physics, g: &pb::Graphics) -> std::io::Result<()> {
        self.frame(Payload::Physics(*p))?;
        self.frame(Payload::Graphics(*g))
    }

    /// Flushes buffered data (the stream stays valid if the process dies later).
    ///
    /// # Errors
    /// I/O errors.
    pub fn flush(&mut self) -> std::io::Result<()> {
        self.out.flush()
    }
}

/// Reads a whole session log.
///
/// # Errors
/// I/O errors or a malformed log.
pub fn read(path: &Path) -> anyhow::Result<Vec<LogEntry>> {
    let mut bytes = Vec::new();
    zstd::Decoder::new(BufReader::new(File::open(path)?))?.read_to_end(&mut bytes)?;
    let mut buf = bytes.as_slice();
    let mut entries = Vec::new();
    let mut physics: Option<pb::Physics> = None;
    while !buf.is_empty() {
        let frame = pb::Frame::decode_length_delimited(&mut buf)?;
        match frame.payload {
            Some(Payload::StaticInfo(s)) => entries.push(LogEntry::Static(s)),
            Some(Payload::Physics(p)) => physics = Some(p),
            Some(Payload::Graphics(g)) => {
                let p = physics.take().ok_or_else(|| anyhow::anyhow!("graphics frame without physics"))?;
                entries.push(LogEntry::Sample(p, g));
            }
            _ => {}
        }
    }
    Ok(entries)
}
