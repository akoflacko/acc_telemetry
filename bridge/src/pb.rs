//! Types generated from `proto/telemetry.proto` (package `acc.telemetry.v1`).

#![allow(clippy::all, clippy::pedantic, missing_debug_implementations)]

include!(concat!(env!("OUT_DIR"), "/acc.telemetry.v1.rs"));
include!(concat!(env!("OUT_DIR"), "/acc.telemetry.v1.serde.rs"));

/// Encoded `FileDescriptorSet` of the protocol.
pub const FILE_DESCRIPTOR_SET: &[u8] =
    include_bytes!(concat!(env!("OUT_DIR"), "/telemetry_descriptor.bin"));
