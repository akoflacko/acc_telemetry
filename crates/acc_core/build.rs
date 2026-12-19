//! Compiles `proto/telemetry.proto` with protox (pure Rust, no `protoc`),
//! then generates prost message types and pbjson serde impls (for `--json`).

use std::{env, fs, path::PathBuf};

use prost::Message as _;

fn main() -> Result<(), Box<dyn std::error::Error>> {
    let proto_dir = PathBuf::from(env::var("CARGO_MANIFEST_DIR")?).join("../../proto");
    let files = [proto_dir.join("telemetry.proto"), proto_dir.join("lap.proto")];
    for f in &files {
        println!("cargo:rerun-if-changed={}", f.display());
    }

    let descriptors = protox::compile(&files, [&proto_dir])?;
    let out_dir = PathBuf::from(env::var("OUT_DIR")?);
    let descriptor_bytes = descriptors.encode_to_vec();
    fs::write(out_dir.join("telemetry_descriptor.bin"), &descriptor_bytes)?;

    prost_build::Config::new().btree_map(["."]).compile_fds(descriptors)?;

    pbjson_build::Builder::new()
        .register_descriptors(&descriptor_bytes)?
        .build(&[".acc.telemetry.v1", ".acc.lap.v1"])?;

    Ok(())
}
