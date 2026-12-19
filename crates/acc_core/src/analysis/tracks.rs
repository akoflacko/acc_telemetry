//! Per-track corner configuration and the segments derived from it.
//!
//! A config lists the corners of a track as ranges of `normalizedCarPosition`
//! (`tracks/<track>.json`, the ACC track id as file name). Everything between
//! two corners is a straight. Configs are embedded in the binary; a JSON file
//! with the same shape can also be loaded at run time.

use serde::{Deserialize, Serialize};

/// One corner (or a chicane treated as one corner).
#[derive(Debug, Clone, PartialEq, Serialize, Deserialize)]
pub struct CornerConfig {
    pub name: String,
    /// Start of the corner (braking zone included), 0..1.
    pub start: f32,
    /// End of the corner (back on full throttle), 0..1. Smaller than `start`
    /// for a corner across the finish line.
    pub end: f32,
}

/// Corners of a track.
#[derive(Debug, Clone, PartialEq, Serialize, Deserialize)]
pub struct TrackConfig {
    /// ACC track id, e.g. `monza`.
    pub track: String,
    /// Display name.
    pub name: String,
    /// Corner boundaries not yet derived from recorded laps.
    #[serde(default)]
    pub provisional: bool,
    /// How the boundaries were obtained.
    #[serde(default)]
    pub source: String,
    pub corners: Vec<CornerConfig>,
}

/// Kind of a segment.
#[derive(Debug, Clone, Copy, PartialEq, Eq, Serialize, Deserialize)]
pub enum SegmentKind {
    Corner,
    Straight,
}

/// A corner or a straight.
#[derive(Debug, Clone, PartialEq, Serialize, Deserialize)]
pub struct Segment {
    /// Position in lap order (0 = first after the line).
    pub index: usize,
    pub name: String,
    pub kind: SegmentKind,
    pub start: f32,
    /// Smaller than `start` when the segment crosses the finish line.
    pub end: f32,
}

impl Segment {
    /// Whether `pos` lies in the segment.
    #[must_use]
    pub fn contains(&self, pos: f32) -> bool {
        if self.start <= self.end {
            (self.start..self.end).contains(&pos)
        } else {
            pos >= self.start || pos < self.end
        }
    }

    /// Length as a fraction of the lap.
    #[must_use]
    pub fn length(&self) -> f32 {
        (self.end - self.start).rem_euclid(1.0)
    }
}

const EMBEDDED: &[&str] = &[include_str!("../../tracks/monza.json")];

/// Errors in a track config.
#[derive(Debug, thiserror::Error)]
pub enum TrackConfigError {
    #[error("invalid track config JSON: {0}")]
    Json(#[from] serde_json::Error),
    #[error("corner {0:?}: positions must be within 0..1")]
    Range(String),
    #[error("corners {0:?} and {1:?} overlap or are out of order")]
    Order(String, String),
}

impl TrackConfig {
    /// Parses and validates a config.
    ///
    /// # Errors
    /// See [`TrackConfigError`].
    pub fn from_json(json: &str) -> Result<Self, TrackConfigError> {
        let config: Self = serde_json::from_str(json)?;
        config.validate()?;
        Ok(config)
    }

    fn validate(&self) -> Result<(), TrackConfigError> {
        for c in &self.corners {
            if !(0.0..=1.0).contains(&c.start) || !(0.0..=1.0).contains(&c.end) {
                return Err(TrackConfigError::Range(c.name.clone()));
            }
        }
        for w in self.corners.windows(2) {
            let (a, b) = (&w[0], &w[1]);
            if a.start > a.end || a.end > b.start {
                return Err(TrackConfigError::Order(a.name.clone(), b.name.clone()));
            }
        }
        Ok(())
    }

    /// The embedded config of `track`, if any.
    #[must_use]
    pub fn embedded(track: &str) -> Option<Self> {
        EMBEDDED.iter().filter_map(|json| Self::from_json(json).ok()).find(|c| c.track == track)
    }

    /// Corners and the straights between them, in lap order.
    #[must_use]
    pub fn segments(&self) -> Vec<Segment> {
        let mut out = Vec::new();
        let corners = &self.corners;
        if corners.is_empty() {
            return vec![Segment {
                index: 0,
                name: "Lap".into(),
                kind: SegmentKind::Straight,
                start: 0.0,
                end: 1.0,
            }];
        }
        let mut push = |name: String, kind, start: f32, end: f32| {
            if (end - start).rem_euclid(1.0) > 1e-4 {
                out.push(Segment { index: 0, name, kind, start, end });
            }
        };
        for (i, c) in corners.iter().enumerate() {
            push(c.name.clone(), SegmentKind::Corner, c.start, c.end);
            let next = &corners[(i + 1) % corners.len()];
            let name = format!("{} → {}", c.name, next.name);
            push(name, SegmentKind::Straight, c.end, next.start);
        }
        // Lap order starts at the segment containing position 0.
        out.sort_by(|a, b| {
            let key = |s: &Segment| if s.contains(0.0) && s.start > s.end { -1.0 } else { s.start };
            key(a).total_cmp(&key(b))
        });
        for (i, s) in out.iter_mut().enumerate() {
            s.index = i;
        }
        out
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn monza_is_embedded_and_covers_the_lap() {
        let monza = TrackConfig::embedded("monza").unwrap();
        assert_eq!(monza.corners.len(), 7);
        let segments = monza.segments();
        let total: f32 = segments.iter().map(Segment::length).sum();
        assert!((total - 1.0).abs() < 1e-4, "segments cover the lap: {total}");
        for p in [0.0, 0.1, 0.5, 0.999] {
            assert_eq!(segments.iter().filter(|s| s.contains(p)).count(), 1, "pos {p}");
        }
        assert!(segments[0].contains(0.0));
        assert_eq!(segments.iter().filter(|s| s.kind == SegmentKind::Corner).count(), 7);
    }

    #[test]
    fn invalid_configs_are_rejected() {
        let bad = r#"{"track":"t","name":"T","corners":[{"name":"a","start":0.5,"end":0.6},{"name":"b","start":0.55,"end":0.7}]}"#;
        assert!(matches!(TrackConfig::from_json(bad), Err(TrackConfigError::Order(..))));
        let range = r#"{"track":"t","name":"T","corners":[{"name":"a","start":0.5,"end":1.6}]}"#;
        assert!(matches!(TrackConfig::from_json(range), Err(TrackConfigError::Range(_))));
    }
}
