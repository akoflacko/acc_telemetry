//! Parsing of shared memory dumps.
//!
//! * `tests/data/synthetic/`: written by `tools/make_synthetic_dump.py`, which
//!   lays the pages out from the documented field list independently of the
//!   Rust structs. Exact values are checked.
//! * `tests/data/real/`: an optional dump recorded from the game with
//!   `acc-bridge --dump crates/acc_core/tests/data/real` while driving. Only sanity
//!   checks, since the values are unknown.

// Values in the dump are exactly representable in f32: exact comparison is intended.
#![allow(clippy::float_cmp)]

use std::path::{Path, PathBuf};

use acc_core::convert;
use acc_core::pb;
use acc_core::shm::{Page, SPageFileGraphic, SPageFilePhysics, SPageFileStatic};

fn data(dir: &str) -> PathBuf {
    PathBuf::from(env!("CARGO_MANIFEST_DIR")).join("tests/data").join(dir)
}

fn load(dir: &Path) -> (SPageFilePhysics, SPageFileGraphic, SPageFileStatic) {
    let read = |name: &str| std::fs::read(dir.join(name)).unwrap_or_else(|e| panic!("{name}: {e}"));
    (
        SPageFilePhysics::from_bytes(&read("physics.bin")).unwrap(),
        SPageFileGraphic::from_bytes(&read("graphics.bin")).unwrap(),
        SPageFileStatic::from_bytes(&read("static.bin")).unwrap(),
    )
}

fn wheels(w: Option<pb::Wheels>) -> [f32; 4] {
    let w = w.expect("wheels");
    [w.front_left, w.front_right, w.rear_left, w.rear_right]
}

#[test]
fn synthetic_dump_parses_to_documented_values() {
    let dir = data("synthetic");
    for (name, size) in [("physics.bin", 800), ("graphics.bin", 1588), ("static.bin", 820)] {
        assert_eq!(std::fs::metadata(dir.join(name)).unwrap().len(), size, "{name}");
    }
    let (raw_p, raw_g, raw_s) = load(&dir);

    // Raw fields, documented names.
    assert_eq!({ raw_p.gear }, 5);
    assert_eq!({ raw_p.rpms }, 8125);
    assert!(({ raw_p.steerAngle } + 0.25).abs() < f32::EPSILON);
    assert_eq!({ raw_p.pitLimiterOn }, 1);
    assert_eq!({ raw_g.TCCUT }, 77);
    assert_eq!({ raw_g.EngineMap }, 88);
    assert_eq!({ raw_g.gapBehind }, 1234);
    assert_eq!(convert::wide_str(&{ raw_g.currentTime }), "1:02.345");
    assert_eq!(convert::wide_str(&{ raw_g.tyreCompound }), "dry_compound");
    assert_eq!(convert::wide_str(&{ raw_g.trackStatus }), "OPTIMUM");
    assert_eq!(convert::wide_str(&{ raw_s.playerName }), "Max");
    assert_eq!(convert::wide_str(&{ raw_s.trackConfiguration }), "default");
    assert_eq!(convert::wide_str(&{ raw_s.wetTyresName }), "WH");

    // Converted messages.
    let p = convert::physics(&raw_p);
    assert_eq!(p.packet_id, 52_001);
    assert_eq!(p.gear, 4, "shared memory 5 = fourth gear");
    assert_eq!(p.rpm, 8125);
    assert_eq!((p.speed_kmh, p.gas, p.brake, p.fuel), (214.25, 0.75, 0.0, 37.5));
    assert_eq!(wheels(p.tyre_pressure), [26.5, 26.25, 27.0, 26.75]);
    assert_eq!(wheels(p.tyre_core_temp), [88.5, 87.0, 84.25, 85.5]);
    assert_eq!(wheels(p.brake_temp), [455.0, 448.5, 320.0, 318.25]);
    assert_eq!((p.tc_active, p.abs_active), (0.5, 0.0));

    let g = convert::graphics(&raw_g);
    assert_eq!(g.packet_id, 17_334);
    assert_eq!(g.status(), pb::AccStatus::Live);
    assert_eq!(g.session(), pb::SessionType::Race);
    assert_eq!(
        (g.current_lap_ms, g.last_lap_ms, g.best_lap_ms, g.delta_lap_ms),
        (62_345, 108_120, 107_455, -431)
    );
    assert!(!g.delta_positive);
    assert_eq!((g.position, g.completed_laps, g.session_index), (4, 9, 1));
    assert_eq!(g.flag(), pb::FlagType::Blue);
    assert_eq!((g.tc_level, g.abs_level), (4, 3));
    assert_eq!((g.fuel_per_lap, g.normalized_car_position), (2.75, 0.625));

    let s = convert::static_info(&raw_s);
    assert_eq!(s.sm_version, "1.9");
    assert_eq!(s.car_model, "ferrari_296_gt3");
    assert_eq!(s.track, "spa");
    assert_eq!((s.max_rpm, s.max_fuel), (8250, 120.0));
}

#[test]
fn real_dump_values() {
    // The dump committed from the game: Aston Martin V8 Vantage GT3 at Monza,
    // practice, in the pit lane. Values read back with the documented offsets.
    let dir = data("real");
    if !dir.join("physics.bin").exists() {
        return;
    }
    let (raw_p, raw_g, raw_s) = load(&dir);
    let (p, g, s) = (convert::physics(&raw_p), convert::graphics(&raw_g), convert::static_info(&raw_s));
    if s.car_model != "amr_v8_vantage_gt3" {
        return; // a different dump was recorded locally
    }
    assert_eq!((s.track.as_str(), s.sector_count, s.max_rpm), ("monza", 3, 7300));
    let car = g.car_position.unwrap();
    assert!((car.x + 340.48).abs() < 0.01 && (car.z - 333.08).abs() < 0.01, "{car:?}");
    // The four wheels around the car position, and the nose: 141° in the game (`heading`).
    let pose = acc_core::recorder::CarPose::new(p.wheel_contact.as_ref(), &car).unwrap();
    assert!((pose.front_axle_m + pose.rear_axle_m - 2.756).abs() < 0.01, "wheelbase {pose:?}");
    assert!((pose.track_width_m - 1.75).abs() < 0.01 && pose.front_axle_m > 1.0, "{pose:?}");
    let game = { raw_p.heading };
    let nose = (-game.sin(), game.cos());
    assert!(
        (pose.heading.cos() - nose.0).abs() < 0.02 && (pose.heading.sin() - nose.1).abs() < 0.02,
        "{pose:?}"
    );
    assert_eq!(g.track_grip(), pb::TrackGrip::Fast);
    assert_eq!(g.rain_intensity(), pb::RainIntensity::None);
    assert!(g.in_pit_lane && !g.in_pit && g.is_valid_lap);
    assert!((p.air_temp - 21.97).abs() < 0.01);
}

#[test]
fn real_dump_is_plausible_if_present() {
    let dir = data("real");
    if !dir.join("physics.bin").exists() {
        eprintln!("no real dump in {}; record one with --dump", dir.display());
        return;
    }
    let (raw_p, raw_g, raw_s) = load(&dir);
    let (p, g, s) = (convert::physics(&raw_p), convert::graphics(&raw_g), convert::static_info(&raw_s));
    assert_eq!(g.status(), pb::AccStatus::Live, "dump is written only while live");
    assert!((0.0..400.0).contains(&p.speed_kmh));
    assert!((-1..=8).contains(&p.gear));
    assert!(p.rpm >= 0 && p.rpm <= s.max_rpm + 1000);
    assert!(s.max_rpm > 4000 && s.max_rpm < 20_000, "max_rpm {}", s.max_rpm);
    assert!(s.max_fuel > 0.0 && s.max_fuel < 200.0);
    assert!(!s.car_model.is_empty() && !s.track.is_empty());
    assert!(s.car_model.is_ascii() && s.track.is_ascii());
    for v in wheels(p.tyre_pressure) {
        assert!((10.0..50.0).contains(&v), "pressure {v}");
    }
    assert!(g.position >= 0 && g.position < 100);
    // Fields added for lap recording.
    assert!(s.sector_count >= 1 && s.sector_count <= 10, "sectors {}", s.sector_count);
    let car = g.car_position.expect("player car found via carID/playerCarID");
    assert!(car.x.abs() < 5000.0 && car.z.abs() < 5000.0 && (car.x != 0.0 || car.z != 0.0), "{car:?}");
    assert_ne!(g.track_grip(), pb::TrackGrip::Unspecified);
    assert_ne!(g.rain_intensity(), pb::RainIntensity::Unspecified);
    assert!((-20.0..60.0).contains(&p.air_temp) && (-20.0..80.0).contains(&p.road_temp));
    assert!((-1.0..=1.0).contains(&p.steer_angle));
    assert!((0.0..=1.0).contains(&g.normalized_car_position));
}
