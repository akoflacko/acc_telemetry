//! Schema migrations. The schema version lives in `PRAGMA user_version`;
//! migration `n` (1-based) upgrades version `n - 1` to `n`. Each runs in its
//! own transaction. Never edit a released migration: append a new one.

use rusqlite::Connection;

const MIGRATIONS: &[&str] = &[
    // v1
    r"
    CREATE TABLE sessions (
        id            INTEGER PRIMARY KEY,
        started_at    TEXT    NOT NULL,                 -- UTC, ISO-8601
        track         TEXT    NOT NULL,
        car_model     TEXT    NOT NULL,
        session_type  INTEGER NOT NULL,
        session_index INTEGER NOT NULL,
        source        TEXT    NOT NULL CHECK (source IN ('live', 'mock', 'import'))
    );

    CREATE TABLE laps (
        id                   INTEGER PRIMARY KEY,
        session_id           INTEGER NOT NULL REFERENCES sessions(id) ON DELETE CASCADE,
        track                TEXT    NOT NULL,
        car_model            TEXT    NOT NULL,
        lap_number           INTEGER NOT NULL,
        lap_time_ms          INTEGER,
        is_valid             INTEGER NOT NULL,
        is_complete          INTEGER NOT NULL,
        is_out_lap           INTEGER NOT NULL,
        is_in_lap            INTEGER NOT NULL,
        has_pit              INTEGER NOT NULL,
        air_temp             REAL,
        road_temp            REAL,
        track_grip           INTEGER,
        rain_intensity       INTEGER,
        clock_s              REAL,
        session_time_left_ms INTEGER,
        setup_name           TEXT,
        note                 TEXT,
        sample_rate_hz       INTEGER NOT NULL,
        sample_count         INTEGER NOT NULL,
        track_length_m       REAL,
        recorded_at          TEXT    NOT NULL
    );
    CREATE INDEX laps_track_car ON laps (track, car_model, lap_time_ms);
    CREATE INDEX laps_session ON laps (session_id);

    CREATE TABLE lap_sectors (
        lap_id  INTEGER NOT NULL REFERENCES laps(id) ON DELETE CASCADE,
        idx     INTEGER NOT NULL,
        time_ms INTEGER NOT NULL,
        PRIMARY KEY (lap_id, idx)
    );

    -- Samples apart from `laps` so that listing laps never loads blobs.
    CREATE TABLE lap_samples (
        lap_id INTEGER PRIMARY KEY REFERENCES laps(id) ON DELETE CASCADE,
        format INTEGER NOT NULL,                        -- blob format version
        data   BLOB    NOT NULL                         -- zstd(protobuf acc.lap.v1.LapSamples)
    );

    -- Best valid, complete lap (not out/in/pit) per track + car.
    CREATE TABLE best_laps (
        track     TEXT    NOT NULL,
        car_model TEXT    NOT NULL,
        lap_id    INTEGER NOT NULL REFERENCES laps(id) ON DELETE CASCADE,
        PRIMARY KEY (track, car_model)
    );

    CREATE TABLE ai_cache (
        lap_id           INTEGER NOT NULL,
        reference_lap_id INTEGER NOT NULL,
        prompt_version   INTEGER NOT NULL,
        provider         TEXT    NOT NULL,
        model            TEXT    NOT NULL,
        created_at       TEXT    NOT NULL,
        response_json    TEXT    NOT NULL,
        PRIMARY KEY (lap_id, reference_lap_id, prompt_version, provider, model)
    );

    -- Non-secret settings only; API keys live in the OS keyring.
    CREATE TABLE settings (
        key   TEXT PRIMARY KEY,
        value TEXT NOT NULL
    );
    ",
];

/// Latest schema version.
pub const LATEST: u32 = MIGRATIONS.len() as u32;

/// Upgrades `conn` to [`LATEST`].
///
/// # Errors
/// SQL errors; a failed migration leaves the previous version intact.
/// [`super::StoreError::TooNew`] when the database was written by a newer app.
pub fn migrate(conn: &mut Connection) -> Result<(), super::StoreError> {
    let current: u32 = conn.pragma_query_value(None, "user_version", |r| r.get(0))?;
    if current > LATEST {
        return Err(super::StoreError::TooNew { found: current, supported: LATEST });
    }
    for (i, sql) in MIGRATIONS.iter().enumerate().skip(current as usize) {
        let version = i as u32 + 1;
        let tx = conn.transaction()?;
        tx.execute_batch(sql)?;
        tx.pragma_update(None, "user_version", version)?;
        tx.commit()?;
        tracing::info!("database migrated to schema v{version}");
    }
    Ok(())
}
