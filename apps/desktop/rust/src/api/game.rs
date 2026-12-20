#![allow(clippy::missing_errors_doc)]
//! The user's ACC installation: where it is, and the track edges in it. The
//! game files are only read; nothing from them is stored or shipped.

use std::path::{Path, PathBuf};
use std::sync::{Arc, Mutex, OnceLock, PoisonError};

use acc_core::analysis::Resampled;
use acc_core::analysis::resample::resample;
use acc_core::pb;
use acc_core::track_edges::{self, TrackEdges};

use crate::host;

const GAME_DIR: &str = "game.dir";

/// The ACC folder in use.
#[derive(Debug, Clone, PartialEq, Eq)]
pub struct GameDirDto {
    /// `None`: ACC was not found.
    pub path: Option<String>,
    /// Chosen by the user rather than found through Steam.
    pub custom: bool,
    /// Tracks with edge data.
    pub tracks: u32,
}

/// Edges of the asphalt, point by point around the lap, m.
#[derive(Debug, Clone, PartialEq)]
pub struct TrackEdgesDto {
    pub left_x: Vec<f32>,
    pub left_z: Vec<f32>,
    pub right_x: Vec<f32>,
    pub right_z: Vec<f32>,
}

/// Axles of a car relative to its position, m.
#[derive(Debug, Clone, Copy, PartialEq)]
pub struct CarShapeDto {
    pub front_axle_m: f32,
    pub rear_axle_m: f32,
    pub track_width_m: f32,
}

/// Where a car was over a lap, on the analysis grid.
#[derive(Debug, Clone, PartialEq)]
pub struct TraceDto {
    /// Lap time, ms.
    pub time_ms: Vec<f32>,
    pub x: Vec<f32>,
    pub z: Vec<f32>,
    /// Direction of the nose, rad, clockwise from east on a north-up map.
    pub heading: Vec<f32>,
    /// False: the lap has no recorded heading, `heading` is the direction of travel.
    pub heading_measured: bool,
    pub shape: CarShapeDto,
}

/// What the live close-up shows around the car.
#[derive(Debug, Clone, PartialEq)]
pub struct LiveTrackDto {
    pub edges: Option<TrackEdgesDto>,
    /// The best lap of the track + car.
    pub best: Option<TraceDto>,
}

/// A GT3 car, for laps recorded without wheel positions.
pub(crate) const DEFAULT_SHAPE: CarShapeDto =
    CarShapeDto { front_axle_m: 1.4, rear_axle_m: 1.35, track_width_m: 1.7 };

pub(crate) fn trace(r: &Resampled) -> TraceDto {
    TraceDto {
        time_ms: r.time_ms.clone(),
        x: r.x.clone(),
        z: r.z.clone(),
        heading: r.heading.clone(),
        heading_measured: r.heading_measured,
        shape: if r.heading_measured && r.track_width_m > 0.0 {
            // Only the wheelbase counts: the first recorded laps split it wrongly.
            let half = f32::midpoint(r.front_axle_m, r.rear_axle_m);
            CarShapeDto { front_axle_m: half, rear_axle_m: half, track_width_m: r.track_width_m }
        } else {
            DEFAULT_SHAPE
        },
    }
}

fn custom_dir() -> anyhow::Result<Option<PathBuf>> {
    Ok(host::host().setting(GAME_DIR)?.filter(|s| !s.is_empty()).map(PathBuf::from))
}

fn current_dir() -> anyhow::Result<(Option<PathBuf>, bool)> {
    static FOUND: OnceLock<Option<PathBuf>> = OnceLock::new();
    Ok(match custom_dir()? {
        Some(dir) => (Some(dir), true),
        None => (FOUND.get_or_init(track_edges::find_game_dir).clone(), false),
    })
}

/// The ACC folder: the one chosen by the user, else the one Steam knows.
pub fn game_dir() -> anyhow::Result<GameDirDto> {
    let (dir, custom) = current_dir()?;
    Ok(GameDirDto {
        tracks: dir.as_deref().map_or(0, track_edges::track_count) as u32,
        path: dir.map(|d| d.display().to_string()),
        custom,
    })
}

/// Chooses the ACC folder by hand; `None` goes back to finding it through Steam.
pub fn set_game_dir(path: Option<String>) -> anyhow::Result<GameDirDto> {
    let path = path.unwrap_or_default();
    let path = path.trim();
    anyhow::ensure!(
        path.is_empty() || track_edges::track_count(Path::new(path)) > 0,
        "no ACC track data in {path}"
    );
    host::host().set_setting(GAME_DIR, path)?;
    game_dir()
}

type Cached = Option<(PathBuf, String, Option<Arc<TrackEdges>>)>;

/// Edges of `track`; `None` when the game is not found or has no data for it.
/// The last track is cached: the files are megabytes.
fn load_edges(track: &str) -> Option<Arc<TrackEdges>> {
    static CACHE: Mutex<Cached> = Mutex::new(None);
    let dir = current_dir().ok()?.0?;
    let mut cache = CACHE.lock().unwrap_or_else(PoisonError::into_inner);
    if let Some((d, t, edges)) = &*cache
        && *d == dir
        && t == track
    {
        return edges.clone();
    }
    let edges = TrackEdges::load(&dir, track)
        .inspect_err(|e| tracing::warn!("no track edges: {e}"))
        .ok()
        .map(Arc::new);
    *cache = Some((dir, track.to_owned(), edges.clone()));
    edges
}

/// Edges of `track` when the lap runs along them (simulated laps do not).
pub(crate) fn edges_for(track: &str, lap: &Resampled) -> Option<TrackEdgesDto> {
    load_edges(track).filter(|e| e.matches(&lap.x, &lap.z)).map(|e| edges_dto(&e))
}

fn edges_dto(e: &TrackEdges) -> TrackEdgesDto {
    TrackEdgesDto {
        left_x: e.left_x.clone(),
        left_z: e.left_z.clone(),
        right_x: e.right_x.clone(),
        right_z: e.right_z.clone(),
    }
}

/// Edges and best lap for the live close-up of `track` + `car_model`.
pub fn live_track(track: String, car_model: String) -> anyhow::Result<LiveTrackDto> {
    let samples = host::host().with_store(|s| {
        Ok(match s.best_lap(&track, &car_model)? {
            Some(best) => s.lap_samples(best.id)?,
            None => None,
        })
    })?;
    let best = samples.and_then(|samples| resample(&samples, 2000).ok());
    let simulated = host::host().subscribe_status().borrow().mock;
    let edges = match &best {
        Some(lap) => edges_for(&track, lap),
        None if simulated => None,
        None => load_edges(&track).map(|e| edges_dto(&e)),
    };
    Ok(LiveTrackDto { edges, best: best.as_ref().map(trace) })
}

/// Position, heading and shape of the live car. From the wheels, which come
/// with every physics frame; the position alone comes three times less often.
pub(crate) fn live_pose(p: &pb::Physics, g: &pb::Graphics) -> Option<(f32, f32, Option<f32>, CarShapeDto)> {
    let wheels = p.wheel_contact.as_ref().and_then(|c| {
        let all = [c.front_left?, c.front_right?, c.rear_left?, c.rear_right?];
        let centre = pb::Vector3 {
            x: all.iter().map(|w| w.x).sum::<f32>() / 4.0,
            y: 0.0,
            z: all.iter().map(|w| w.z).sum::<f32>() / 4.0,
        };
        let pose = acc_core::recorder::CarPose::new(Some(c))?;
        let shape = CarShapeDto {
            front_axle_m: pose.front_axle_m,
            rear_axle_m: pose.rear_axle_m,
            track_width_m: pose.track_width_m,
        };
        Some((centre.x, centre.z, Some(pose.heading), shape))
    });
    wheels.or_else(|| g.car_position.map(|c| (c.x, c.z, None, DEFAULT_SHAPE)))
}
