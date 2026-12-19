//! Writes `fixtures/sessions/mock_session.acclog`: 7 laps of the mock source
//! logged at 10 Hz, covering an out lap, clean laps, an invalid lap, an in lap
//! with a pit stop and the following out lap.
//!
//!     cargo run -p acc_core --example record_mock_session

use std::path::PathBuf;
use std::time::{Duration, Instant};

use acc_core::pb::frame::Payload;
use acc_core::pump::Pump;
use acc_core::session_log::SessionLogWriter;
use acc_core::source::MockSource;

const RATE_HZ: u32 = 10;
const LAPS: i32 = 7;

fn main() -> anyhow::Result<()> {
    let dir = PathBuf::from(env!("CARGO_MANIFEST_DIR")).join("../../fixtures/sessions");
    std::fs::create_dir_all(&dir)?;
    let path = dir.join("mock_session.acclog");
    let mut log = SessionLogWriter::create(&path)?;
    let t0 = Instant::now();
    let tick = Duration::from_secs(1) / RATE_HZ;
    let mut pump = Pump::with_tick_rate(MockSource::manual(), t0, false, RATE_HZ);
    let mut samples = 0u32;
    for i in 0.. {
        pump.source_mut().step(tick);
        let out = pump.tick(t0 + tick * i);
        for frame in &out.frames {
            if let Some(Payload::StaticInfo(s)) = &frame.payload {
                log.statics(s)?;
            }
        }
        if let Some((p, g)) = out.sample {
            log.sample(&p, &g)?;
            samples += 1;
            // Stop a little into the lap after the last one we need.
            if g.completed_laps >= LAPS && g.normalized_car_position > 0.1 && !g.in_pit_lane {
                break;
            }
        }
    }
    drop(log);
    println!("{} ({samples} samples, {} bytes)", path.display(), std::fs::metadata(&path)?.len());
    Ok(())
}
