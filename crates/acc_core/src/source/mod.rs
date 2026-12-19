//! Where page snapshots come from: the game ([`LiveSource`]) or a simulator
//! ([`MockSource`]). Both produce the same raw page structs, so `--mock`
//! exercises the whole conversion pipeline.

mod live;
mod mock;

pub use live::LiveSource;
pub use mock::MockSource;

use crate::shm::{RawPages, SPageFileGraphic, SPageFilePhysics, SPageFileStatic, ShmError};

/// A provider of shared memory snapshots.
pub trait Source: Send {
    /// (Re)opens the shared memory. Called while disconnected, at most once a second.
    ///
    /// # Errors
    /// Whatever prevented opening; the caller retries later.
    fn connect(&mut self) -> Result<(), ShmError>;
    /// Releases the shared memory.
    fn disconnect(&mut self);
    /// Whether [`Source::connect`] succeeded and [`Source::disconnect`] was not called since.
    fn is_connected(&self) -> bool;
    /// Copy of the physics page; `None` while disconnected.
    fn physics(&mut self) -> Option<SPageFilePhysics>;
    /// Copy of the graphics page; `None` while disconnected.
    fn graphics(&mut self) -> Option<SPageFileGraphic>;
    /// Copy of the static page; `None` while disconnected.
    fn statics(&mut self) -> Option<SPageFileStatic>;
    /// Raw bytes of all pages, for `--dump`; `None` while disconnected.
    fn raw(&mut self) -> Option<RawPages>;
    /// True for simulated data.
    fn is_mock(&self) -> bool;
}

impl<S: Source + ?Sized> Source for Box<S> {
    fn connect(&mut self) -> Result<(), ShmError> {
        (**self).connect()
    }
    fn disconnect(&mut self) {
        (**self).disconnect();
    }
    fn is_connected(&self) -> bool {
        (**self).is_connected()
    }
    fn physics(&mut self) -> Option<SPageFilePhysics> {
        (**self).physics()
    }
    fn graphics(&mut self) -> Option<SPageFileGraphic> {
        (**self).graphics()
    }
    fn statics(&mut self) -> Option<SPageFileStatic> {
        (**self).statics()
    }
    fn raw(&mut self) -> Option<RawPages> {
        (**self).raw()
    }
    fn is_mock(&self) -> bool {
        (**self).is_mock()
    }
}
