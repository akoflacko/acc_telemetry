//! Types generated from `proto/telemetry.proto` (package `acc.telemetry.v1`,
//! re-exported at this level) and `proto/lap.proto` (package `acc.lap.v1`,
//! module [`lap`]).

#![allow(clippy::all, clippy::pedantic, missing_debug_implementations)]

/// Generated modules, nested like the protobuf packages so that cross-package
/// references resolve.
pub mod acc {
    pub mod telemetry {
        pub mod v1 {
            include!(concat!(env!("OUT_DIR"), "/acc.telemetry.v1.rs"));
            include!(concat!(env!("OUT_DIR"), "/acc.telemetry.v1.serde.rs"));
        }
    }
    pub mod lap {
        pub mod v1 {
            include!(concat!(env!("OUT_DIR"), "/acc.lap.v1.rs"));
            include!(concat!(env!("OUT_DIR"), "/acc.lap.v1.serde.rs"));
        }
    }
}

pub use acc::lap::v1 as lap;
pub use acc::telemetry::v1::*;

/// Encoded `FileDescriptorSet` of the protocol.
pub const FILE_DESCRIPTOR_SET: &[u8] = include_bytes!(concat!(env!("OUT_DIR"), "/telemetry_descriptor.bin"));
