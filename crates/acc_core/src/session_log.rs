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
#[allow(clippy::large_enum_variant)] // nearly every entry is a sample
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

/// Sample rate of a log, Hz (to the nearest 10), from the lap timer.
#[must_use]
pub fn sample_rate_hz(entries: &[LogEntry]) -> u32 {
    let times = entries.iter().filter_map(|e| match e {
        LogEntry::Sample(_, g) => Some(g.current_lap_ms),
        LogEntry::Static(_) => None,
    });
    let (mut total_ms, mut count, mut previous) = (0i64, 0i64, 0);
    for t in times {
        // Skips the timer standing still before a lap, restarts and gaps.
        if previous > 0 && (0..=500).contains(&(t - previous)) {
            total_ms += i64::from(t - previous);
            count += 1;
        }
        previous = t;
    }
    if total_ms == 0 {
        return 100;
    }
    ((count * 1000) as f64 / total_ms as f64 / 10.0).round().max(1.0) as u32 * 10
}
