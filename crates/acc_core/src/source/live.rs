use crate::shm::{AccMemory, RawPages, SPageFileGraphic, SPageFilePhysics, SPageFileStatic, ShmError};

use super::Source;

/// Reads the ACC shared memory (Windows).
#[derive(Debug, Default)]
pub struct LiveSource {
    memory: Option<AccMemory>,
}

impl LiveSource {
    #[must_use]
    pub fn new() -> Self {
        Self::default()
    }
}

impl Source for LiveSource {
    fn connect(&mut self) -> Result<(), ShmError> {
        self.memory = Some(AccMemory::open()?);
        Ok(())
    }

    fn disconnect(&mut self) {
        self.memory = None;
    }

    fn is_connected(&self) -> bool {
        self.memory.is_some()
    }

    fn physics(&mut self) -> Option<SPageFilePhysics> {
        self.memory.as_ref().map(AccMemory::physics)
    }

    fn graphics(&mut self) -> Option<SPageFileGraphic> {
        self.memory.as_ref().map(AccMemory::graphics)
    }

    fn statics(&mut self) -> Option<SPageFileStatic> {
        self.memory.as_ref().map(AccMemory::statics)
    }

    fn raw(&mut self) -> Option<RawPages> {
        self.memory.as_ref().map(AccMemory::raw)
    }

    fn is_mock(&self) -> bool {
        false
    }
}
