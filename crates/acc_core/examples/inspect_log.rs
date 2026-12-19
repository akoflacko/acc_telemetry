//! Prints a summary of a session log: `cargo run -p acc_core --example inspect_log -- FILE`.
use acc_core::session_log::{self, LogEntry};

fn main() -> anyhow::Result<()> {
    let path = std::env::args().nth(1).ok_or_else(|| anyhow::anyhow!("usage: inspect_log FILE"))?;
    let entries = session_log::read(std::path::Path::new(&path))?;
    let mut last = None;
    for e in &entries {
        match e {
            LogEntry::Static(s) => {
                println!("static: {} / {} sectors={}", s.track, s.car_model, s.sector_count);
            }
            LogEntry::Sample(_, g) => {
                let key = (g.completed_laps, g.in_pit_lane, g.in_pit, g.is_valid_lap);
                if last != Some(key) {
                    println!(
                        "laps={} pos={:.3} t={} last={} pit_lane={} pit={} valid={}",
                        g.completed_laps,
                        g.normalized_car_position,
                        g.current_lap_ms,
                        g.last_lap_ms,
                        g.in_pit_lane,
                        g.in_pit,
                        g.is_valid_lap
                    );
                    last = Some(key);
                }
            }
        }
    }
    println!("{} entries", entries.len());
    Ok(())
}
