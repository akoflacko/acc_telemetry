//! Edges of the asphalt, read from the user's own ACC installation.
//!
//! The game ships `AC2/Content/Cache/<track>/fastlane.ai` for every track: the
//! line its AI drivers follow, a point every ~5 m, with the distance to the
//! left and right edge. The coordinates are the ones of the shared memory. The
//! files belong to Kunos, so they are read in place and never copied, stored
//! or shipped.
//!
//! Layout (version 8, little endian), found by inspection and checked against
//! recorded laps:
//! ```text
//! i32 version, i32 count, i32, i32
//! count × { f64 x, f64 y, f64 z, f64 distance, i32 index }   36 bytes
//! i32 count
//! count × { 20 × f32 }: [5] metres to the left edge, [6] to the right   80 bytes
//! ```

use std::path::{Path, PathBuf};

/// Supported `fastlane.ai` version.
pub const VERSION: i32 = 8;
const HEADER: usize = 16;
const POINT: usize = 36;
const DETAIL: usize = 80;
const SIDE_LEFT: usize = 20;
const SIDE_RIGHT: usize = 24;
/// Wider than any track; a larger distance means a misread file.
const MAX_SIDE_M: f32 = 60.0;
/// A lap farther than this from the line (median) is on another layout, or
/// simulated.
pub const MAX_LINE_DISTANCE_M: f32 = 15.0;

/// Why the edges are not available.
#[derive(Debug, thiserror::Error)]
pub enum TrackEdgesError {
    #[error("no edge data for track {0:?}")]
    UnknownTrack(String),
    #[error(transparent)]
    Io(#[from] std::io::Error),
    #[error("unsupported fastlane.ai: {0}")]
    Format(String),
}

/// Left and right edge of a closed track, point by point, m.
#[derive(Debug, Clone, PartialEq, Default)]
pub struct TrackEdges {
    pub left_x: Vec<f32>,
    pub left_z: Vec<f32>,
    pub right_x: Vec<f32>,
    pub right_z: Vec<f32>,
}

fn i32_at(b: &[u8], at: usize) -> Option<i32> {
    Some(i32::from_le_bytes(b.get(at..at + 4)?.try_into().ok()?))
}

fn f32_at(b: &[u8], at: usize) -> Option<f32> {
    Some(f32::from_le_bytes(b.get(at..at + 4)?.try_into().ok()?))
}

fn f64_at(b: &[u8], at: usize) -> Option<f64> {
    Some(f64::from_le_bytes(b.get(at..at + 8)?.try_into().ok()?))
}

impl TrackEdges {
    /// Parses a `fastlane.ai`.
    ///
    /// # Errors
    /// [`TrackEdgesError::Format`] for another version or implausible values.
    pub fn parse(bytes: &[u8]) -> Result<Self, TrackEdgesError> {
        let bad = |why: &str| TrackEdgesError::Format(why.to_owned());
        let version = i32_at(bytes, 0).ok_or_else(|| bad("empty file"))?;
        if version != VERSION {
            return Err(TrackEdgesError::Format(format!("version {version}")));
        }
        let n = i32_at(bytes, 4).and_then(|n| usize::try_from(n).ok()).unwrap_or(0);
        if !(10..=200_000).contains(&n) {
            return Err(TrackEdgesError::Format(format!("{n} points")));
        }
        let details = HEADER + n * POINT;
        if i32_at(bytes, details) != Some(n as i32) || bytes.len() < details + 4 + n * DETAIL {
            return Err(bad("unexpected layout"));
        }
        let point = |i: usize| {
            let at = HEADER + i * POINT;
            Some((f64_at(bytes, at)? as f32, f64_at(bytes, at + 16)? as f32))
        };
        let line: Vec<(f32, f32)> = (0..n).map_while(point).collect();
        let mut out = Self::default();
        for i in 0..n {
            let at = details + 4 + i * DETAIL;
            let side = |o: usize| f32_at(bytes, at + o).filter(|s| (0.0..=MAX_SIDE_M).contains(s));
            let (Some(left), Some(right)) = (side(SIDE_LEFT), side(SIDE_RIGHT)) else {
                return Err(bad("implausible track width"));
            };
            let (a, b) = (line[(i + n - 1) % n], line[(i + 1) % n]);
            let (dx, dz) = (b.0 - a.0, b.1 - a.1);
            let length = dx.hypot(dz);
            if !(0.01..=200.0).contains(&length) {
                return Err(bad("implausible point spacing"));
            }
            // Right of the direction of travel (north = −Z up): (−dz, dx).
            let (rx, rz) = (-dz / length, dx / length);
            let (x, z) = line[i];
            out.left_x.push(x - rx * left);
            out.left_z.push(z - rz * left);
            out.right_x.push(x + rx * right);
            out.right_z.push(z + rz * right);
        }
        Ok(out)
    }

    /// Reads the edges of `track` (the ACC track id) from the game folder.
    ///
    /// # Errors
    /// See [`TrackEdgesError`].
    pub fn load(game_dir: &Path, track: &str) -> Result<Self, TrackEdgesError> {
        // The id may come from an imported lap file: never let it be a path.
        let id = track.to_ascii_lowercase();
        if id.is_empty() || !id.bytes().all(|b| b.is_ascii_alphanumeric() || b == b'_') {
            return Err(TrackEdgesError::UnknownTrack(track.to_owned()));
        }
        let file = cache_dir(game_dir).join(id).join("fastlane.ai");
        if !file.is_file() {
            return Err(TrackEdgesError::UnknownTrack(track.to_owned()));
        }
        Self::parse(&std::fs::read(file)?)
    }

    /// Whether a path (X/Z, m) runs along this track.
    #[must_use]
    pub fn matches(&self, x: &[f32], z: &[f32]) -> bool {
        let step = (x.len() / 100).max(1);
        let mut distances: Vec<f32> = x
            .iter()
            .zip(z)
            .step_by(step)
            .map(|(&px, &pz)| {
                (0..self.left_x.len())
                    .map(|i| {
                        let cx = f32::midpoint(self.left_x[i], self.right_x[i]);
                        let cz = f32::midpoint(self.left_z[i], self.right_z[i]);
                        (px - cx).hypot(pz - cz)
                    })
                    .fold(f32::MAX, f32::min)
            })
            .collect();
        if distances.is_empty() {
            return false;
        }
        distances.sort_by(f32::total_cmp);
        distances[distances.len() / 2] <= MAX_LINE_DISTANCE_M
    }
}

fn cache_dir(game_dir: &Path) -> PathBuf {
    game_dir.join("AC2").join("Content").join("Cache")
}

/// Number of tracks with edge data in `game_dir`; 0 = not an ACC folder.
#[must_use]
pub fn track_count(game_dir: &Path) -> usize {
    std::fs::read_dir(cache_dir(game_dir))
        .map_or(0, |d| d.flatten().filter(|e| e.path().join("fastlane.ai").is_file()).count())
}

/// Steam library folders listed in `libraryfolders.vdf`.
fn library_paths(vdf: &str) -> Vec<PathBuf> {
    vdf.lines()
        .filter_map(|line| line.trim().strip_prefix("\"path\""))
        .map(|rest| PathBuf::from(rest.trim().trim_matches('"').replace("\\\\", "\\")))
        .collect()
}

#[cfg(windows)]
fn steam_dir() -> Option<PathBuf> {
    let key = winreg::RegKey::predef(winreg::enums::HKEY_CURRENT_USER).open_subkey("Software\\Valve\\Steam");
    let path: Option<String> = key.and_then(|k| k.get_value("SteamPath")).ok();
    path.map(PathBuf::from).or_else(|| Some(PathBuf::from("C:\\Program Files (x86)\\Steam")))
}

#[cfg(not(windows))]
fn steam_dir() -> Option<PathBuf> {
    None // the game is Windows only
}

/// The ACC installation found through Steam, on any drive.
#[must_use]
pub fn find_game_dir() -> Option<PathBuf> {
    let steam = steam_dir()?;
    let vdf = std::fs::read_to_string(steam.join("steamapps").join("libraryfolders.vdf")).unwrap_or_default();
    std::iter::once(steam)
        .chain(library_paths(&vdf))
        .map(|lib| lib.join("steamapps").join("common").join("Assetto Corsa Competizione"))
        .find(|dir| track_count(dir) > 0)
}

#[cfg(test)]
mod tests {
    use super::*;

    /// A circle of radius 100 m driven clockwise on a north-up map (a right
    /// turn all the way), 3 m to the left edge and 7 m to the right.
    fn circle() -> Vec<u8> {
        let n = 100;
        let mut b = Vec::new();
        for v in [VERSION, n, 0, 0] {
            b.extend(v.to_le_bytes());
        }
        for i in 0..n {
            let a = f64::from(i) / f64::from(n) * std::f64::consts::TAU;
            for v in [100.0 * a.cos(), 0.0, 100.0 * a.sin(), f64::from(i)] {
                b.extend(v.to_le_bytes());
            }
            b.extend(i.to_le_bytes());
        }
        b.extend(n.to_le_bytes());
        for _ in 0..n {
            for k in 0..20 {
                let v: f32 = if k == 5 {
                    3.0
                } else if k == 6 {
                    7.0
                } else {
                    0.0
                };
                b.extend(v.to_le_bytes());
            }
        }
        b
    }

    #[test]
    fn edges_lie_on_their_sides() {
        let e = TrackEdges::parse(&circle()).unwrap();
        assert_eq!(e.left_x.len(), 100);
        for i in 0..100 {
            // A right turn: the centre of the circle is on the right.
            assert!((e.left_x[i].hypot(e.left_z[i]) - 103.0).abs() < 0.01);
            assert!((e.right_x[i].hypot(e.right_z[i]) - 93.0).abs() < 0.01);
        }
        let on: (Vec<f32>, Vec<f32>) =
            (0..50).map(|i| (i as f32 * 0.1).sin_cos()).map(|(s, c)| (98.0 * c, 98.0 * s)).unzip();
        assert!(e.matches(&on.0, &on.1));
        let off: Vec<f32> = on.0.iter().map(|x| x + 500.0).collect();
        assert!(!e.matches(&off, &on.1), "another layout or a simulated track");
        assert!(!e.matches(&[], &[]));
    }

    #[test]
    fn other_formats_are_rejected() {
        let good = circle();
        assert!(TrackEdges::parse(&[]).is_err());
        assert!(TrackEdges::parse(&good[..good.len() - 1]).is_err(), "truncated");
        let mut newer = good.clone();
        newer[0] = 9;
        assert!(matches!(TrackEdges::parse(&newer), Err(TrackEdgesError::Format(m)) if m == "version 9"));
        let mut shifted = good;
        let side = HEADER + 100 * POINT + 4 + SIDE_LEFT;
        shifted[side..side + 4].copy_from_slice(&(-1.0f32).to_le_bytes());
        assert!(TrackEdges::parse(&shifted).is_err(), "negative width");
    }

    #[test]
    fn track_ids_are_not_paths() {
        for id in ["", "..", "../../secret", "a/b", "c:\\x"] {
            assert!(
                matches!(TrackEdges::load(Path::new("."), id), Err(TrackEdgesError::UnknownTrack(_))),
                "{id}"
            );
        }
    }

    #[test]
    fn steam_libraries_are_listed() {
        let vdf = "\"libraryfolders\"\n{\n\t\"0\"\n\t{\n\t\t\"path\"\t\t\"C:\\\\Steam\"\n\t}\n\t\"1\"\n\t{\n\t\t\"path\"\t\t\"D:\\\\Games\"\n\t}\n}";
        assert_eq!(library_paths(vdf), [PathBuf::from("C:\\Steam"), PathBuf::from("D:\\Games")]);
    }

    /// Every track of the installed game. Run on a PC with ACC:
    /// `cargo test -p acc_core installed_game -- --ignored --nocapture`
    #[test]
    #[ignore = "needs an ACC installation"]
    fn installed_game_tracks_parse() {
        let dir = find_game_dir().expect("ACC not found through Steam");
        let mut failed = Vec::new();
        for entry in std::fs::read_dir(cache_dir(&dir)).unwrap().flatten() {
            let id = entry.file_name().to_string_lossy().into_owned();
            match TrackEdges::load(&dir, &id) {
                Ok(e) => {
                    let w: Vec<f32> = (0..e.left_x.len())
                        .map(|i| (e.left_x[i] - e.right_x[i]).hypot(e.left_z[i] - e.right_z[i]))
                        .collect();
                    let mean = w.iter().sum::<f32>() / w.len() as f32;
                    println!("{id}: {} points, width {mean:.1} m", w.len());
                    assert!((6.0..25.0).contains(&mean), "{id}: {mean}");
                }
                Err(e) => failed.push(format!("{id}: {e}")),
            }
        }
        assert!(failed.is_empty(), "{failed:#?}");
    }
}
