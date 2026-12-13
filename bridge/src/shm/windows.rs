//! Read-only views of the ACC memory-mapped files (Windows only).

use std::marker::PhantomData;

use windows::Win32::Foundation::{CloseHandle, HANDLE};
use windows::Win32::System::Memory::{
    FILE_MAP_READ, MEMORY_MAPPED_VIEW_ADDRESS, MapViewOfFile, OpenFileMappingW, UnmapViewOfFile,
};
use windows::core::HSTRING;

use super::ShmError;
use super::snapshot::Page;

/// An open, read-only view of one page. Never hands out references into the
/// mapping: [`Mapping::snapshot`] copies the bytes out.
pub(super) struct Mapping<P: Page> {
    handle: HANDLE,
    view: MEMORY_MAPPED_VIEW_ADDRESS,
    _page: PhantomData<P>,
}

// SAFETY: the handle and the view are process-wide kernel objects; the view is
// only read through volatile copies, so moving the owner between threads is fine.
unsafe impl<P: Page> Send for Mapping<P> {}

impl<P: Page> std::fmt::Debug for Mapping<P> {
    fn fmt(&self, f: &mut std::fmt::Formatter<'_>) -> std::fmt::Result {
        f.debug_struct("Mapping").field("name", &P::MAPPING_NAME).finish_non_exhaustive()
    }
}

impl<P: Page> Mapping<P> {
    /// Opens an existing mapping created by the game.
    pub(super) fn open() -> Result<Self, ShmError> {
        let name = HSTRING::from(P::MAPPING_NAME);
        // SAFETY: `name` is a valid NUL-terminated wide string that outlives the call.
        let handle = unsafe { OpenFileMappingW(FILE_MAP_READ.0, false, &name) }.map_err(|e| {
            ShmError::Open { page: P::MAPPING_NAME, reason: e.message() }
        })?;
        // SAFETY: `handle` is a valid file mapping handle; mapping P::SIZE bytes
        // read-only. Fails (null view) if the section is smaller than P::SIZE.
        let view = unsafe { MapViewOfFile(handle, FILE_MAP_READ, 0, 0, P::SIZE) };
        if view.Value.is_null() {
            let reason = windows::core::Error::from_thread().message();
            // SAFETY: `handle` is valid and owned by us.
            let _ = unsafe { CloseHandle(handle) };
            return Err(ShmError::Map { page: P::MAPPING_NAME, reason });
        }
        Ok(Self { handle, view, _page: PhantomData })
    }

    /// Copies the whole page out of the mapping.
    ///
    /// The game writes concurrently, so the copy uses volatile 32-bit reads
    /// (all pages are a multiple of 4 bytes and 4-byte aligned by the OS).
    pub(super) fn snapshot_bytes(&self) -> Vec<u8> {
        const WORD: usize = size_of::<u32>();
        const { assert!(PAGES_ARE_WHOLE_WORDS) };
        let base = self.view.Value.cast::<u32>().cast_const();
        let mut out = Vec::with_capacity(P::SIZE);
        for i in 0..P::SIZE / WORD {
            // SAFETY: the view maps at least P::SIZE bytes (MapViewOfFile
            // succeeded for that length) and views are page aligned, so every
            // `base.add(i)` for i < SIZE/4 is in bounds and aligned.
            let word = unsafe { base.add(i).read_volatile() };
            out.extend_from_slice(&word.to_ne_bytes());
        }
        out
    }

    pub(super) fn snapshot(&self) -> P {
        P::from_bytes(&self.snapshot_bytes()).expect("snapshot has exactly SIZE bytes")
    }
}

const PAGES_ARE_WHOLE_WORDS: bool = super::layout::PHYSICS_SIZE % 4 == 0
    && super::layout::GRAPHICS_SIZE % 4 == 0
    && super::layout::STATIC_SIZE % 4 == 0;

impl<P: Page> Drop for Mapping<P> {
    fn drop(&mut self) {
        // SAFETY: `view` and `handle` were returned by MapViewOfFile /
        // OpenFileMappingW, are owned by `self` and released exactly once.
        unsafe {
            let _ = UnmapViewOfFile(self.view);
            let _ = CloseHandle(self.handle);
        }
    }
}
