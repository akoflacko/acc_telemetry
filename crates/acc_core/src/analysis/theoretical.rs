//! Theoretical best lap: the sum of the best parts of different laps.

use serde::Serialize;

/// The best time of one part and which lap set it.
#[derive(Debug, Clone, PartialEq, Serialize)]
pub struct BestPart {
    pub name: String,
    pub time_ms: f32,
    pub lap_id: i64,
}

/// A theoretical best built from parts.
#[derive(Debug, Clone, PartialEq, Serialize)]
pub struct TheoreticalBest {
    pub total_ms: f32,
    pub parts: Vec<BestPart>,
}

/// Best of every column of `times` (one row per lap: `(lap_id, part times)`).
/// Rows with a different number of parts than `names` are ignored. `None`
/// when no row qualifies.
#[must_use]
pub fn theoretical_best(names: &[String], times: &[(i64, Vec<f32>)]) -> Option<TheoreticalBest> {
    let rows: Vec<&(i64, Vec<f32>)> =
        times.iter().filter(|(_, t)| t.len() == names.len() && t.iter().all(|&v| v > 0.0)).collect();
    if rows.is_empty() || names.is_empty() {
        return None;
    }
    let parts: Vec<BestPart> = names
        .iter()
        .enumerate()
        .filter_map(|(i, name)| {
            let (lap_id, time_ms) =
                rows.iter().map(|(id, t)| (*id, t[i])).min_by(|a, b| a.1.total_cmp(&b.1))?;
            Some(BestPart { name: name.clone(), time_ms, lap_id })
        })
        .collect();
    Some(TheoreticalBest { total_ms: parts.iter().map(|p| p.time_ms).sum(), parts })
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn picks_the_best_part_of_each_lap() {
        let names: Vec<String> = ["S1", "S2", "S3"].map(String::from).to_vec();
        let laps = vec![
            (1, vec![30_000.0, 35_200.0, 27_000.0]),
            (2, vec![30_400.0, 34_900.0, 27_300.0]),
            (3, vec![29_900.0, 35_500.0, 27_100.0]),
            (4, vec![1.0, 2.0]), // wrong shape: ignored
        ];
        let best = theoretical_best(&names, &laps).unwrap();
        assert_eq!(best.parts.iter().map(|p| p.lap_id).collect::<Vec<_>>(), vec![3, 2, 1]);
        assert!((best.total_ms - (29_900.0 + 34_900.0 + 27_000.0)).abs() < 1e-3);
        assert!(theoretical_best(&names, &[]).is_none());
    }
}
