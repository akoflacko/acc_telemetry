//! The strict answer format and its validation.

use serde::{Deserialize, Serialize};

use super::summary::AiSummary;

/// One of the three places with the biggest loss.
#[derive(Debug, Clone, PartialEq, Serialize, Deserialize)]
pub struct Loss {
    /// Segment name exactly as in the summary.
    pub segment: String,
    /// Time lost there, s (positive).
    pub time_lost_s: f32,
    /// Why, in one or two sentences.
    pub reason: String,
}

/// Advice for one corner.
#[derive(Debug, Clone, PartialEq, Serialize, Deserialize)]
pub struct CornerAdvice {
    pub segment: String,
    pub advice: String,
}

/// The model's analysis.
#[derive(Debug, Clone, PartialEq, Serialize, Deserialize)]
#[serde(deny_unknown_fields)]
pub struct AiAnalysis {
    /// Overall conclusion.
    pub summary: String,
    /// At most three, biggest first.
    pub top_losses: Vec<Loss>,
    /// One entry per corner of the summary.
    pub corners: Vec<CornerAdvice>,
}

/// The JSON schema shown to the model (and documented in the prompt).
pub const SCHEMA: &str = r#"{
  "summary": "string: overall conclusion, 2-4 sentences",
  "top_losses": [
    { "segment": "segment name exactly as in the data", "time_lost_s": 0.123, "reason": "string" }
  ],
  "corners": [
    { "segment": "corner name exactly as in the data", "advice": "string: one concrete suggestion" }
  ]
}"#;

/// Removes Markdown code fences some models add around JSON.
fn strip_fences(text: &str) -> &str {
    let t = text.trim();
    let t = t.strip_prefix("```json").or_else(|| t.strip_prefix("```")).unwrap_or(t);
    t.strip_suffix("```").unwrap_or(t).trim()
}

/// Parses and validates an answer against `summary`.
///
/// # Errors
/// A description of what is wrong, to send back to the model on retry.
pub fn parse(text: &str, summary: &AiSummary) -> Result<AiAnalysis, String> {
    let answer: AiAnalysis =
        serde_json::from_str(strip_fences(text)).map_err(|e| format!("invalid JSON: {e}"))?;
    if answer.summary.trim().is_empty() {
        return Err("\"summary\" is empty".into());
    }
    if answer.top_losses.is_empty() || answer.top_losses.len() > 3 {
        return Err(format!("\"top_losses\" must have 1 to 3 items, got {}", answer.top_losses.len()));
    }
    let known = |name: &str| summary.segments.iter().any(|s| s.name == name);
    for loss in &answer.top_losses {
        if !known(&loss.segment) {
            return Err(format!("unknown segment {:?} in top_losses", loss.segment));
        }
        if !loss.time_lost_s.is_finite() || loss.reason.trim().is_empty() {
            return Err(format!("incomplete top_losses item for {:?}", loss.segment));
        }
    }
    let corners: Vec<&str> =
        summary.segments.iter().filter(|s| s.kind == "corner").map(|s| s.name.as_str()).collect();
    for advice in &answer.corners {
        if !corners.contains(&advice.segment.as_str()) {
            return Err(format!("unknown corner {:?} in corners", advice.segment));
        }
        if advice.advice.trim().is_empty() {
            return Err(format!("empty advice for {:?}", advice.segment));
        }
    }
    if answer.corners.is_empty() && !corners.is_empty() {
        return Err("\"corners\" is empty".into());
    }
    Ok(answer)
}
