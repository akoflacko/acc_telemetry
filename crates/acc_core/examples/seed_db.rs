//! Fills a database with the laps of a session log, for demos and
//! screenshots of the desktop app.
//!
//!     cargo run -p acc_core --example seed_db -- DB [SESSION_LOG]
//!
//! The log defaults to `fixtures/sessions/mock_session.acclog`.

use std::path::PathBuf;

use acc_core::recorder::{Recorder, RecorderEvent};
use acc_core::session_log::{self, LogEntry};
use acc_core::store::{SessionSource, Store};

fn main() -> anyhow::Result<()> {
    let mut args = std::env::args().skip(1);
    let db = PathBuf::from(args.next().ok_or_else(|| anyhow::anyhow!("usage: seed_db DB [SESSION_LOG]"))?);
    let log = args.next();
    let source = if log.is_some() { SessionSource::Live } else { SessionSource::Mock };
    let log = log.map_or_else(
        || PathBuf::from(env!("CARGO_MANIFEST_DIR")).join("../../fixtures/sessions/mock_session.acclog"),
        PathBuf::from,
    );
    let mut store = Store::open(&db)?;
    let (mut session, mut laps) = (0, 0);
    let entries = session_log::read(&log)?;
    let mut recorder = Recorder::new(session_log::sample_rate_hz(&entries));
    for entry in entries {
        match entry {
            LogEntry::Static(s) => recorder.on_static(&s),
            LogEntry::Sample(p, g) => {
                for event in recorder.push(&p, &g) {
                    match event {
                        RecorderEvent::SessionStarted(meta) => {
                            session = store.insert_session(&meta, source)?;
                        }
                        RecorderEvent::LapCompleted(lap) => {
                            store.insert_lap(session, &lap)?;
                            laps += 1;
                        }
                    }
                }
            }
        }
    }
    println!("{laps} laps added to {}", db.display());
    Ok(())
}
