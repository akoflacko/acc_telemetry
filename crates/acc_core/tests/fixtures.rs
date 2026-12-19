//! The shared fixtures in `fixtures/` decode to exactly the JSON written next
//! to them. The Dart test suite (`app/test/fixtures_test.dart`) checks the same
//! files, so both sides agree on the wire format.

use std::fs;
use std::path::PathBuf;

use acc_core::pb::{self, frame::Payload};
use prost::Message as _;
use serde_json::Value;

fn dir() -> PathBuf {
    PathBuf::from(env!("CARGO_MANIFEST_DIR")).join("../../fixtures")
}

fn cases() -> Vec<String> {
    let mut names: Vec<String> = fs::read_dir(dir())
        .unwrap()
        .filter_map(Result::ok)
        .filter_map(|e| e.file_name().to_str()?.strip_suffix(".json").map(str::to_owned))
        .collect();
    names.sort();
    assert!(names.len() >= 9, "fixtures missing: {names:?}");
    names
}

fn decode(name: &str) -> pb::Frame {
    let bytes = fs::read(dir().join(name)).unwrap_or_else(|e| panic!("{name}: {e} (run gen_fixtures)"));
    pb::Frame::decode(bytes.as_slice()).unwrap_or_else(|e| panic!("{name}: {e}"))
}

fn expected(name: &str) -> Value {
    serde_json::from_str(&fs::read_to_string(dir().join(format!("{name}.json"))).unwrap()).unwrap()
}

#[test]
fn every_fixture_decodes_to_its_json() {
    for name in cases() {
        let frame = decode(&format!("{name}.bin"));
        let actual = serde_json::to_value(&frame).unwrap();
        assert_eq!(actual, expected(&name), "{name}");
    }
}

#[test]
fn encoding_is_reproducible() {
    for name in cases() {
        let from_json: pb::Frame = serde_json::from_value(expected(&name)).unwrap();
        let bytes = fs::read(dir().join(format!("{name}.bin"))).unwrap();
        assert_eq!(from_json.encode_to_vec(), bytes, "{name}: regenerate with gen_fixtures");
    }
}

#[test]
fn unknown_fields_are_skipped() {
    assert_eq!(decode("forward_compat_unknown_field.bin"), decode("physics_live.bin"));
}

#[test]
fn spot_checks() {
    let Some(Payload::Physics(p)) = decode("physics_reverse.bin").payload else { panic!() };
    assert_eq!(p.gear, -1);
    let Some(Payload::Physics(p)) = decode("physics_neutral.bin").payload else { panic!() };
    assert_eq!(p.gear, 0);
    assert!(p.tyre_pressure.is_none());
    let Some(Payload::Graphics(g)) = decode("graphics_race.bin").payload else { panic!() };
    assert_eq!((g.status(), g.flag(), g.delta_lap_ms), (pb::AccStatus::Live, pb::FlagType::Yellow, -1250));
    let Some(Payload::StaticInfo(s)) = decode("static_info.bin").payload else { panic!() };
    assert_eq!(s.track, "nürburgring");
    assert_eq!(decode("empty_frame.bin").payload, None);
}
