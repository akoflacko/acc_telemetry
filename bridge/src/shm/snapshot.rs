//! Byte buffer -> page struct conversion. The only place where page structs are
//! materialised from raw bytes.

use super::layout::{
    GRAPHICS_SIZE, PHYSICS_SIZE, SPageFileGraphic, SPageFilePhysics, SPageFileStatic, STATIC_SIZE,
};
use super::ShmError;

/// A page type that can be decoded from its shared memory bytes.
///
/// Sealed: implemented only for the three page structs in [`super::layout`],
/// all of which are plain old data (every bit pattern is a valid value).
pub trait Page: Copy + sealed::Sealed {
    /// Documented size of the page in bytes.
    const SIZE: usize;
    /// Name of the memory-mapped file, e.g. `Local\acpmf_physics`.
    const MAPPING_NAME: &'static str;

    /// Copies a page out of `bytes`. Extra trailing bytes are ignored (newer
    /// game builds may append fields).
    ///
    /// # Errors
    /// [`ShmError::TooShort`] if `bytes` is shorter than [`Page::SIZE`].
    fn from_bytes(bytes: &[u8]) -> Result<Self, ShmError> {
        if bytes.len() < Self::SIZE {
            return Err(ShmError::TooShort {
                page: Self::MAPPING_NAME,
                expected: Self::SIZE,
                actual: bytes.len(),
            });
        }
        // SAFETY: `bytes` holds at least `size_of::<Self>()` (== SIZE, checked
        // at compile time in layout.rs) readable bytes; `read_unaligned` has no
        // alignment requirement; `Self` is POD (integers, floats and arrays of
        // them), so any byte pattern is a valid value.
        Ok(unsafe { bytes.as_ptr().cast::<Self>().read_unaligned() })
    }

    /// An all-zero page.
    #[must_use]
    fn zeroed() -> Self {
        Self::from_bytes(&vec![0u8; Self::SIZE]).expect("buffer has exactly SIZE bytes")
    }

    /// The raw bytes of this page, e.g. for dumps and test fixtures.
    #[must_use]
    fn to_bytes(&self) -> Vec<u8> {
        let mut out = vec![0u8; Self::SIZE];
        // SAFETY: `out` has exactly `size_of::<Self>()` bytes; `write_unaligned`
        // has no alignment requirement.
        unsafe { out.as_mut_ptr().cast::<Self>().write_unaligned(*self) };
        out
    }
}

mod sealed {
    pub trait Sealed {}
    impl Sealed for super::SPageFilePhysics {}
    impl Sealed for super::SPageFileGraphic {}
    impl Sealed for super::SPageFileStatic {}
}

impl Page for SPageFilePhysics {
    const SIZE: usize = PHYSICS_SIZE;
    const MAPPING_NAME: &'static str = r"Local\acpmf_physics";
}

impl Page for SPageFileGraphic {
    const SIZE: usize = GRAPHICS_SIZE;
    const MAPPING_NAME: &'static str = r"Local\acpmf_graphics";
}

impl Page for SPageFileStatic {
    const SIZE: usize = STATIC_SIZE;
    const MAPPING_NAME: &'static str = r"Local\acpmf_static";
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn roundtrip_and_short_input() {
        let mut p = SPageFilePhysics::zeroed();
        p.speedKmh = 123.5;
        p.gear = 3;
        let bytes = p.to_bytes();
        assert_eq!(bytes.len(), 800);
        assert_eq!(&bytes[28..32], &123.5f32.to_le_bytes());
        let back = SPageFilePhysics::from_bytes(&bytes).unwrap();
        assert_eq!({ back.gear }, 3);
        assert!(matches!(
            SPageFileStatic::from_bytes(&[0; 10]),
            Err(ShmError::TooShort { expected: 820, actual: 10, .. })
        ));
    }
}
