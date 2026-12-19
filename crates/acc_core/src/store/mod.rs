//! Local storage: `SQLite` (rusqlite) for metadata and settings, lap samples as
//! zstd-compressed protobuf blobs.

pub mod laps;
pub mod migrations;

pub use laps::{LapFilter, LapRow, SessionRow, SessionSource};

use std::path::Path;

use rusqlite::{Connection, OptionalExtension as _, params};

/// Storage errors.
#[derive(Debug, thiserror::Error)]
pub enum StoreError {
    #[error("database error: {0}")]
    Sql(#[from] rusqlite::Error),
    #[error("database schema v{found} is newer than this app supports (v{supported})")]
    TooNew { found: u32, supported: u32 },
}

/// The application database.
#[derive(Debug)]
pub struct Store {
    conn: Connection,
}

impl Store {
    /// Opens (creating if needed) and migrates the database at `path`.
    ///
    /// # Errors
    /// See [`StoreError`].
    pub fn open(path: &Path) -> Result<Self, StoreError> {
        Self::init(Connection::open(path)?)
    }

    /// An in-memory database (tests).
    ///
    /// # Errors
    /// See [`StoreError`].
    pub fn in_memory() -> Result<Self, StoreError> {
        Self::init(Connection::open_in_memory()?)
    }

    fn init(mut conn: Connection) -> Result<Self, StoreError> {
        conn.pragma_update(None, "foreign_keys", true)?;
        conn.pragma_update(None, "journal_mode", "WAL")?;
        migrations::migrate(&mut conn)?;
        Ok(Self { conn })
    }

    /// Schema version of the open database.
    ///
    /// # Errors
    /// SQL errors.
    pub fn schema_version(&self) -> Result<u32, StoreError> {
        Ok(self.conn.pragma_query_value(None, "user_version", |r| r.get(0))?)
    }

    /// A setting, `None` when unset.
    ///
    /// # Errors
    /// SQL errors.
    pub fn setting(&self, key: &str) -> Result<Option<String>, StoreError> {
        Ok(self
            .conn
            .query_row("SELECT value FROM settings WHERE key = ?1", [key], |r| r.get(0))
            .optional()?)
    }

    /// Sets a setting.
    ///
    /// # Errors
    /// SQL errors.
    pub fn set_setting(&self, key: &str, value: &str) -> Result<(), StoreError> {
        self.conn.execute(
            "INSERT INTO settings (key, value) VALUES (?1, ?2)
             ON CONFLICT (key) DO UPDATE SET value = excluded.value",
            params![key, value],
        )?;
        Ok(())
    }

    #[cfg(test)]
    pub(crate) fn conn(&self) -> &Connection {
        &self.conn
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn migrates_and_stores_settings() {
        let store = Store::in_memory().unwrap();
        assert_eq!(store.schema_version().unwrap(), migrations::LATEST);
        assert_eq!(store.setting("ws_port").unwrap(), None);
        store.set_setting("ws_port", "9100").unwrap();
        store.set_setting("ws_port", "9200").unwrap();
        assert_eq!(store.setting("ws_port").unwrap().as_deref(), Some("9200"));
        let tables: i64 = store
            .conn()
            .query_row("SELECT count(*) FROM sqlite_master WHERE type = 'table'", [], |r| r.get(0))
            .unwrap();
        assert_eq!(tables, 7);
    }

    #[test]
    fn reopening_is_idempotent_and_refuses_newer_schema() {
        let dir = tempfile::tempdir().unwrap();
        let path = dir.path().join("acc.sqlite");
        Store::open(&path).unwrap().set_setting("k", "v").unwrap();
        let store = Store::open(&path).unwrap();
        assert_eq!(store.setting("k").unwrap().as_deref(), Some("v"));
        store.conn().pragma_update(None, "user_version", migrations::LATEST + 1).unwrap();
        drop(store);
        assert!(matches!(Store::open(&path), Err(StoreError::TooNew { .. })));
    }
}

/// Key of a cached AI answer.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct AiCacheKey {
    pub lap_id: i64,
    pub reference_lap_id: i64,
    pub prompt_version: i32,
    pub provider: String,
    pub model: String,
}

impl Store {
    /// A cached AI answer (JSON) and when it was made.
    ///
    /// # Errors
    /// SQL errors.
    pub fn ai_cached(&self, key: &AiCacheKey) -> Result<Option<(String, String)>, StoreError> {
        Ok(self
            .conn
            .query_row(
                "SELECT response_json, created_at FROM ai_cache
                 WHERE lap_id = ?1 AND reference_lap_id = ?2 AND prompt_version = ?3 AND provider = ?4 AND model = ?5",
                params![key.lap_id, key.reference_lap_id, key.prompt_version, key.provider, key.model],
                |r| Ok((r.get(0)?, r.get(1)?)),
            )
            .optional()?)
    }

    /// Stores (replaces) an AI answer.
    ///
    /// # Errors
    /// SQL errors.
    pub fn ai_cache_put(&self, key: &AiCacheKey, response_json: &str) -> Result<(), StoreError> {
        self.conn.execute(
            "INSERT INTO ai_cache (lap_id, reference_lap_id, prompt_version, provider, model, created_at, response_json)
             VALUES (?1, ?2, ?3, ?4, ?5, ?6, ?7)
             ON CONFLICT (lap_id, reference_lap_id, prompt_version, provider, model)
             DO UPDATE SET created_at = excluded.created_at, response_json = excluded.response_json",
            params![
                key.lap_id,
                key.reference_lap_id,
                key.prompt_version,
                key.provider,
                key.model,
                laps::now_utc(),
                response_json
            ],
        )?;
        Ok(())
    }
}
