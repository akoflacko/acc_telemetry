//! Builds a track corner config from recorded laps.
//!
//!     cargo run -p acc_core --example detect_corners -- session1.acclog [session2.acclog ...]
//!     cargo run -p acc_core --example detect_corners -- --db acc_telemetry.sqlite --track monza
//!
//! Clean laps (valid, complete, no pit) are resampled, corners are detected
//! on each (speed minimum, braking before, full throttle after) and merged.
//! Names come from the embedded config of the track (nearest apex) when it
//! has one. Corners of that config without a speed minimum (taken flat out,
//! like Curva Biassono in a GT3) are kept as they are. Prints the JSON to put in `crates/acc_core/tracks/<track>.json`.

use std::path::PathBuf;

use acc_core::analysis::detect::{DetectedCorner, detect_corners, merge_laps};
use acc_core::analysis::resample::resample;
use acc_core::analysis::tracks::{CornerConfig, TrackConfig};
use acc_core::analysis::{DEFAULT_GRID_POINTS, track_config};
use acc_core::recorder::{Recorder, RecorderEvent};
use acc_core::session_log::{self, LogEntry};
use acc_core::store::{LapFilter, Store};

fn main() -> anyhow::Result<()> {
    let args: Vec<String> = std::env::args().skip(1).collect();
    let mut laps: Vec<Vec<DetectedCorner>> = Vec::new();
    let mut track = String::new();
    let mut sources = Vec::new();
    if let Some(i) = args.iter().position(|a| a == "--db") {
        let db = PathBuf::from(args.get(i + 1).ok_or_else(|| anyhow::anyhow!("--db FILE"))?);
        let t = args.iter().position(|a| a == "--track").and_then(|i| args.get(i + 1)).cloned();
        let store = Store::open(&db)?;
        for lap in store.laps(&LapFilter { track: t.clone(), clean_only: true, ..LapFilter::default() })? {
            if let Some(samples) = store.lap_samples(lap.id)? {
                laps.push(detect_corners(&resample(&samples, DEFAULT_GRID_POINTS)?));
                track.clone_from(&lap.track);
            }
        }
        sources.push(db.display().to_string());
    } else {
        for file in &args {
            let entries = session_log::read(&PathBuf::from(file))?;
            let mut recorder = Recorder::new(session_log::sample_rate_hz(&entries));
            for entry in entries {
                match entry {
                    LogEntry::Static(s) => {
                        track.clone_from(&s.track);
                        recorder.on_static(&s);
                    }
                    LogEntry::Sample(p, g) => {
                        for event in recorder.push(&p, &g) {
                            if let RecorderEvent::LapCompleted(lap) = event
                                && lap.flags.is_clean()
                            {
                                laps.push(detect_corners(&resample(&lap.samples, DEFAULT_GRID_POINTS)?));
                            }
                        }
                    }
                }
            }
            sources.push(file.clone());
        }
    }
    anyhow::ensure!(!laps.is_empty(), "no clean laps found");
    let merged = merge_laps(&laps);
    let known = track_config(&track);
    let mut corners: Vec<CornerConfig> = merged
        .iter()
        .enumerate()
        .map(|(i, c)| {
            let name = known
                .corners
                .iter()
                .filter(|k| k.start <= c.apex && c.apex <= k.end)
                .map(|k| k.name.clone())
                .next()
                .unwrap_or_else(|| format!("T{}", i + 1));
            CornerConfig { name, start: round(c.start), end: round(c.end) }
        })
        .collect();
    for k in &known.corners {
        if corners.iter().all(|c| c.name != k.name && (k.end <= c.start || c.end <= k.start)) {
            eprintln!("{} not detected (flat out?): kept from the current config", k.name);
            corners.push(k.clone());
        }
    }
    corners.sort_by(|a, b| a.start.total_cmp(&b.start));
    let config = TrackConfig {
        name: known.name.clone(),
        track,
        provisional: false,
        source: format!("detected from {} clean laps ({})", laps.len(), sources.join(", ")),
        corners,
    };
    println!("{}", serde_json::to_string_pretty(&config)?);
    eprintln!("min speeds: {:?}", merged.iter().map(|c| c.min_speed_kmh.round()).collect::<Vec<_>>());
    Ok(())
}

fn round(v: f32) -> f32 {
    (v * 1000.0).round() / 1000.0
}
