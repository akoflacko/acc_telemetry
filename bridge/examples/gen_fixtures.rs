//! Regenerates the binary fixtures shared by the Rust and Dart test suites.
//!
//! For every `fixtures/<name>.json` (a `Frame` in canonical proto3 JSON,
//! written by hand) writes `fixtures/<name>.bin` (the protobuf encoding).
//! Also writes `forward_compat_unknown_field.bin`: `physics_live.bin` followed
//! by a field the current schema does not know, which both decoders must skip.
//!
//!     cargo run -p acc-bridge --example gen_fixtures

use std::fs;
use std::path::PathBuf;

use acc_bridge::pb;
use anyhow::Context as _;
use prost::Message as _;

/// Frame field 15 (not in the schema), varint 1.
pub const UNKNOWN_FIELD: [u8; 2] = [0x78, 0x01];

fn main() -> anyhow::Result<()> {
    let dir = PathBuf::from(env!("CARGO_MANIFEST_DIR")).join("../fixtures");
    let mut names: Vec<_> = fs::read_dir(&dir)?
        .filter_map(Result::ok)
        .map(|e| e.path())
        .filter(|p| p.extension().is_some_and(|e| e == "json"))
        .collect();
    names.sort();
    for json_path in names {
        let json = fs::read_to_string(&json_path)?;
        let frame: pb::Frame = serde_json::from_str(&json)
            .with_context(|| format!("{} is not a valid Frame", json_path.display()))?;
        let bin_path = json_path.with_extension("bin");
        fs::write(&bin_path, frame.encode_to_vec())?;
        println!("{} ({} bytes)", bin_path.display(), frame.encoded_len());
    }
    let mut compat = fs::read(dir.join("physics_live.bin"))?;
    compat.extend_from_slice(&UNKNOWN_FIELD);
    fs::write(dir.join("forward_compat_unknown_field.bin"), compat)?;
    Ok(())
}
