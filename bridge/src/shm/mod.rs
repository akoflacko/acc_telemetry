//! ACC shared memory access.
//!
//! This is the only module of the crate that contains `unsafe` code
//! (`snapshot.rs`: bytes -> POD struct; `windows.rs`: Win32 file mapping).
//! Everything exported from here is a safe API that works with *copies* of the
//! pages; nothing outside this module ever sees a pointer into the live mapping.

#![allow(unsafe_code)]

pub mod layout;
mod snapshot;
#[cfg(windows)]
mod windows;

pub use layout::{SPageFileGraphic, SPageFilePhysics, SPageFileStatic};
pub use snapshot::Page;

/// Shared memory errors. None of them is fatal for the bridge: it reports the
/// state to the clients and retries.
#[derive(Debug, thiserror::Error)]
pub enum ShmError {
    /// The mapping does not exist: ACC is not running.
    #[error("cannot open {page}: {reason}")]
    Open { page: &'static str, reason: String },
    /// The mapping exists but could not be mapped (e.g. smaller than documented).
    #[error("cannot map {page}: {reason}")]
    Map { page: &'static str, reason: String },
    /// A byte buffer is shorter than the documented page size.
    #[error("{page}: expected at least {expected} bytes, got {actual}")]
    TooShort { page: &'static str, expected: usize, actual: usize },
    /// Shared memory is only available on Windows.
    #[error("ACC shared memory is only available on Windows (use --mock)")]
    Unsupported,
}

/// Raw bytes of all three pages, as written by `--dump`.
#[derive(Debug, Clone)]
pub struct RawPages {
    pub physics: Vec<u8>,
    pub graphics: Vec<u8>,
    pub statics: Vec<u8>,
}

/// The three ACC pages, opened read-only.
#[derive(Debug)]
pub struct AccMemory {
    #[cfg(windows)]
    physics: windows::Mapping<SPageFilePhysics>,
    #[cfg(windows)]
    graphics: windows::Mapping<SPageFileGraphic>,
    #[cfg(windows)]
    statics: windows::Mapping<SPageFileStatic>,
    /// Keeps the struct unconstructible outside this module on every OS.
    _private: (),
}

/// How many times a page is re-copied when the game wrote to it mid-copy.
#[cfg(windows)]
const TORN_READ_RETRIES: usize = 3;

impl AccMemory {
    /// Opens `Local\acpmf_physics`, `Local\acpmf_graphics` and `Local\acpmf_static`.
    ///
    /// # Errors
    /// [`ShmError::Open`] when ACC is not running, [`ShmError::Map`] when a page
    /// is smaller than documented, [`ShmError::Unsupported`] off Windows.
    #[cfg(windows)]
    pub fn open() -> Result<Self, ShmError> {
        Ok(Self {
            physics: windows::Mapping::open()?,
            graphics: windows::Mapping::open()?,
            statics: windows::Mapping::open()?,
            _private: (),
        })
    }

    /// Off Windows there is no ACC shared memory.
    ///
    /// # Errors
    /// Always [`ShmError::Unsupported`].
    #[cfg(not(windows))]
    pub fn open() -> Result<Self, ShmError> {
        Err(ShmError::Unsupported)
    }

    /// A consistent copy of the physics page (re-read if `packetId` moved
    /// while copying).
    #[must_use]
    pub fn physics(&self) -> SPageFilePhysics {
        #[cfg(windows)]
        {
            stable(|| self.physics.snapshot(), |p| p.packetId)
        }
        #[cfg(not(windows))]
        unreachable_off_windows()
    }

    /// A consistent copy of the graphics page.
    #[must_use]
    pub fn graphics(&self) -> SPageFileGraphic {
        #[cfg(windows)]
        {
            stable(|| self.graphics.snapshot(), |g| g.packetId)
        }
        #[cfg(not(windows))]
        unreachable_off_windows()
    }

    /// A copy of the static page (written once per session by the game).
    #[must_use]
    pub fn statics(&self) -> SPageFileStatic {
        #[cfg(windows)]
        {
            self.statics.snapshot()
        }
        #[cfg(not(windows))]
        unreachable_off_windows()
    }

    /// Raw copies of all three pages.
    #[must_use]
    pub fn raw(&self) -> RawPages {
        #[cfg(windows)]
        {
            RawPages {
                physics: self.physics.snapshot_bytes(),
                graphics: self.graphics.snapshot_bytes(),
                statics: self.statics.snapshot_bytes(),
            }
        }
        #[cfg(not(windows))]
        unreachable_off_windows()
    }
}

/// `AccMemory` cannot be constructed off Windows, so its methods cannot run.
#[cfg(not(windows))]
fn unreachable_off_windows() -> ! {
    unreachable!("AccMemory::open always fails off Windows")
}

/// Copies a page until two consecutive copies agree on the packet id: the game
/// bumps `packetId` on every write, so an unchanged id means no write happened
/// in between and the copy is not torn.
#[cfg(windows)]
fn stable<P: Copy>(read: impl Fn() -> P, packet_id: impl Fn(&P) -> i32) -> P {
    let mut page = read();
    for _ in 0..TORN_READ_RETRIES {
        let again = read();
        if packet_id(&again) == packet_id(&page) {
            return again;
        }
        page = again;
    }
    page
}
