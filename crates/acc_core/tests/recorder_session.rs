//! Lap detection on a recorded session log (fixtures/sessions/*.acclog).

use std::path::PathBuf;

use acc_core::recorder::{LapFlags, RecordedLap, Recorder, RecorderEvent};
use acc_core::session_log::{self, LogEntry};
use acc_core::store::{LapFilter, SessionSource, Store};

fn fixture(name: &str) -> PathBuf {
    PathBuf::from(env!("CARGO_MANIFEST_DIR")).join("../../fixtures/sessions").join(name)
}

fn replay(name: &str, rate_hz: u32) -> (Vec<RecorderEvent>, usize) {
    let entries = session_log::read(&fixture(name)).unwrap();
    let mut recorder = Recorder::new(rate_hz);
    let mut events = Vec::new();
    for entry in &entries {
        match entry {
            LogEntry::Static(s) => recorder.on_static(s),
            LogEntry::Sample(p, g) => events.extend(recorder.push(p, g)),
        }
    }
    events.extend(recorder.flush());
    (events, entries.len())
}

fn laps(events: &[RecorderEvent]) -> Vec<&RecordedLap> {
    events
        .iter()
        .filter_map(|e| match e {
            RecorderEvent::LapCompleted(l) => Some(l.as_ref()),
            RecorderEvent::SessionStarted(_) => None,
        })
        .collect()
}

#[test]
fn mock_session_laps_are_classified() {
    let (events, _) = replay("mock_session.acclog", 10);
    assert!(
        matches!(&events[0], RecorderEvent::SessionStarted(m) if m.track == "monza" && m.sector_count == 3)
    );
    let laps = laps(&events);
    let summary: Vec<(i32, LapFlags)> = laps.iter().map(|l| (l.lap_number, l.flags)).collect();
    let clean = LapFlags { valid: true, complete: true, ..LapFlags::default() };
    assert_eq!(
        summary,
        vec![
            (1, LapFlags { out_lap: true, pit: true, ..clean }), // session starts in the pit box
            (2, clean),
            (3, clean),
            (4, LapFlags { valid: false, ..clean }), // track limits
            (5, clean),
            (6, LapFlags { in_lap: true, ..clean }), // ends in the pit lane
            (7, LapFlags { out_lap: true, pit: true, ..clean }), // pit stop, then out
        ],
        "{summary:#?}"
    );
    for lap in &laps {
        let time = lap.lap_time_ms.expect("every closed lap has a time");
        assert!((60_000..200_000).contains(&time), "lap {} time {time}", lap.lap_number);
        // The samples cover the lap: last iCurrentTime within a sample of the lap time.
        let last_t = *lap.samples.t_ms.last().unwrap();
        assert!((time - last_t).abs() <= 150, "lap {}: {time} vs last sample {last_t}", lap.lap_number);
        // Crossing the finish line: the lap starts near position 0 and ends near 1.
        assert!(
            lap.samples.pos[0] < 0.01 || lap.flags.out_lap,
            "lap {} starts at {}",
            lap.lap_number,
            lap.samples.pos[0]
        );
        assert!(
            *lap.samples.pos.last().unwrap() > 0.99,
            "lap {} ends at {:?}",
            lap.lap_number,
            lap.samples.pos.last()
        );
    }
    for lap in laps.iter().filter(|l| l.flags.is_clean()) {
        assert_eq!(lap.sector_ms.len(), 3, "lap {}", lap.lap_number);
        assert_eq!(lap.sector_ms.iter().sum::<i32>(), lap.lap_time_ms.unwrap());
        assert!((5_700.0..5_900.0).contains(&lap.track_length_m), "length {}", lap.track_length_m);
        assert!(lap.conditions.air_temp > 0.0 && lap.conditions.road_temp > 0.0);
    }
}

#[test]
fn laps_are_stored_with_samples_and_best_per_track_and_car() {
    let (events, _) = replay("mock_session.acclog", 10);
    let mut store = Store::in_memory().unwrap();
    let mut session = None;
    let mut ids = Vec::new();
    for event in &events {
        match event {
            RecorderEvent::SessionStarted(meta) => {
                session = Some(store.insert_session(meta, SessionSource::Mock).unwrap());
            }
            RecorderEvent::LapCompleted(lap) => {
                ids.push((store.insert_lap(session.unwrap(), lap).unwrap(), lap));
            }
        }
    }
    let rows = store.laps(&LapFilter::default()).unwrap();
    assert_eq!(rows.len(), 7);
    let clean = store.laps(&LapFilter { clean_only: true, ..LapFilter::default() }).unwrap();
    assert_eq!(clean.iter().map(|l| l.lap_number).collect::<Vec<_>>(), vec![5, 3, 2]);

    let fastest_clean = clean.iter().min_by_key(|l| l.lap_time_ms).unwrap();
    let best = store.best_lap("monza", "porsche_992_gt3_r").unwrap().unwrap();
    assert_eq!(best.id, fastest_clean.id);
    assert!(best.is_best);
    assert!(store.best_lap("monza", "other_car").unwrap().is_none(), "best is per track + car");

    // Samples round-trip through the zstd blob.
    let (id, lap) = ids[1];
    assert_eq!(store.lap_samples(id).unwrap().unwrap(), lap.samples);
    assert_eq!(store.lap(id).unwrap().unwrap().sector_ms, lap.sector_ms);

    // Notes, and best lap recomputed on delete.
    store.set_lap_notes(best.id, Some("low downforce"), Some("tyres cold")).unwrap();
    let noted = store.lap(best.id).unwrap().unwrap();
    assert_eq!(
        (noted.setup_name.as_deref(), noted.note.as_deref()),
        (Some("low downforce"), Some("tyres cold"))
    );
    store.delete_lap(best.id).unwrap();
    let next = store.best_lap("monza", "porsche_992_gt3_r").unwrap().unwrap();
    assert_ne!(next.id, best.id);
    assert!(next.lap_time_ms >= best.lap_time_ms);
    assert_eq!(store.track_car_pairs().unwrap(), vec![("monza".to_owned(), "porsche_992_gt3_r".to_owned())]);
}
