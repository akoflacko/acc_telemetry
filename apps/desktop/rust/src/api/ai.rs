//! AI analysis for the desktop UI: preview, run (cached), ask.

#![allow(clippy::missing_errors_doc)]

use acc_core::ai::secrets::{self, Keyring, SecretStore as _};
use acc_core::ai::{
    self, AiError, AiSummary, Gemini, LlmProvider, OpenAiCompatible, PROMPT_VERSION, ProviderKind,
};
use acc_core::reports;
use acc_core::store::AiCacheKey;

use super::analysis::reference_for;
use super::settings::{load_ai_settings, load_analysis_settings, provider_kind, window};
use crate::host;

/// Exactly what will be sent.
#[derive(Debug, Clone, PartialEq)]
pub struct AiPreviewDto {
    pub provider: String,
    pub model: String,
    pub system: String,
    pub user: String,
    /// Whether a cached answer exists (pressing the button shows it).
    pub cached: bool,
}

/// A place with a big loss.
#[derive(Debug, Clone, PartialEq)]
pub struct AiLossDto {
    pub segment: String,
    pub time_lost_s: f32,
    pub reason: String,
}

/// Advice for a corner.
#[derive(Debug, Clone, PartialEq)]
pub struct AiAdviceDto {
    pub segment: String,
    pub advice: String,
}

/// The model's analysis.
#[derive(Debug, Clone, PartialEq)]
pub struct AiAnswerDto {
    pub summary: String,
    pub top_losses: Vec<AiLossDto>,
    pub corners: Vec<AiAdviceDto>,
    pub from_cache: bool,
    /// UTC ISO-8601
    pub created_at: String,
    pub provider: String,
    pub model: String,
}

/// Why a request failed (shown to the user).
#[derive(Debug, Clone, PartialEq)]
pub enum AiFailureKind {
    NoApiKey,
    Offline,
    Timeout,
    RateLimited,
    Unauthorized,
    InvalidResponse,
    Provider,
}

/// Result of an AI request.
#[derive(Debug, Clone, PartialEq)]
pub enum AiOutcomeDto {
    Answer(AiAnswerDto),
    Failed { kind: AiFailureKind, message: String, retry_after_s: Option<u64> },
}

/// Result of a question.
#[derive(Debug, Clone, PartialEq)]
pub enum AiTextOutcomeDto {
    Answer(String),
    Failed { kind: AiFailureKind, message: String, retry_after_s: Option<u64> },
}

fn failure(e: &AiError) -> (AiFailureKind, Option<u64>) {
    match e {
        AiError::NoApiKey(_) => (AiFailureKind::NoApiKey, None),
        AiError::Offline(_) => (AiFailureKind::Offline, None),
        AiError::Timeout => (AiFailureKind::Timeout, None),
        AiError::RateLimited { retry_after_s } => (AiFailureKind::RateLimited, *retry_after_s),
        AiError::Unauthorized(_) => (AiFailureKind::Unauthorized, None),
        AiError::InvalidResponse(_) => (AiFailureKind::InvalidResponse, None),
        AiError::Http { .. } => (AiFailureKind::Provider, None),
    }
}

fn provider() -> anyhow::Result<Result<Box<dyn LlmProvider>, AiError>> {
    let settings = load_ai_settings()?;
    let kind = provider_kind()?;
    let key = Keyring.get(&secrets::api_key_name(kind.id())).ok().flatten().unwrap_or_default();
    Ok(match kind {
        ProviderKind::Gemini if key.is_empty() => Err(AiError::NoApiKey("Gemini".into())),
        ProviderKind::Gemini => {
            Ok(Box::new(Gemini { base_url: settings.base_url, model: settings.model, api_key: key }))
        }
        // Local servers (Ollama) need no key.
        ProviderKind::OpenAiCompatible => Ok(Box::new(OpenAiCompatible {
            base_url: settings.base_url,
            model: settings.model,
            api_key: key,
        })),
    })
}

fn summary(lap_id: i64, reference_id: Option<i64>) -> anyhow::Result<(i64, AiSummary)> {
    let reference = reference_for(lap_id, reference_id)?;
    let grid = load_analysis_settings()?.grid_points as usize;
    let window = window()?;
    host::host().with_store(|s| {
        let (lap, reference_row, _, a) = reports::analyze_laps(s, lap_id, reference, window, grid)?;
        Ok((reference, ai::summary::build(&lap, &reference_row, &a, window)))
    })
}

fn cache_key(lap_id: i64, reference: i64) -> anyhow::Result<AiCacheKey> {
    let settings = load_ai_settings()?;
    Ok(AiCacheKey {
        lap_id,
        reference_lap_id: reference,
        prompt_version: PROMPT_VERSION,
        provider: settings.provider,
        model: settings.model,
    })
}

/// The request that "Analyse with AI" would send. Makes no network call.
pub fn ai_preview(lap_id: i64, reference_id: Option<i64>) -> anyhow::Result<AiPreviewDto> {
    let (reference, summary) = summary(lap_id, reference_id)?;
    let request = ai::analysis_request(&summary);
    let key = cache_key(lap_id, reference)?;
    let cached = host::host().with_store(|s| Ok(s.ai_cached(&key)?.is_some()))?;
    Ok(AiPreviewDto {
        provider: key.provider,
        model: key.model,
        system: request.system,
        user: request.user,
        cached,
    })
}

fn answer_dto(a: ai::AiAnalysis, from_cache: bool, created_at: String, key: &AiCacheKey) -> AiAnswerDto {
    AiAnswerDto {
        summary: a.summary,
        top_losses: a
            .top_losses
            .into_iter()
            .map(|l| AiLossDto { segment: l.segment, time_lost_s: l.time_lost_s, reason: l.reason })
            .collect(),
        corners: a
            .corners
            .into_iter()
            .map(|c| AiAdviceDto { segment: c.segment, advice: c.advice })
            .collect(),
        from_cache,
        created_at,
        provider: key.provider.clone(),
        model: key.model.clone(),
    }
}

/// Runs the analysis. Without `refresh` a cached answer is returned without
/// any request.
pub fn ai_analyze(lap_id: i64, reference_id: Option<i64>, refresh: bool) -> anyhow::Result<AiOutcomeDto> {
    let (reference, summary) = summary(lap_id, reference_id)?;
    let key = cache_key(lap_id, reference)?;
    if !refresh && let Some((json, created_at)) = host::host().with_store(|s| Ok(s.ai_cached(&key)?))? {
        if let Ok(answer) = serde_json::from_str::<ai::AiAnalysis>(&json) {
            return Ok(AiOutcomeDto::Answer(answer_dto(answer, true, created_at, &key)));
        }
    }
    let provider = match provider()? {
        Ok(p) => p,
        Err(e) => {
            let (kind, retry_after_s) = failure(&e);
            return Ok(AiOutcomeDto::Failed { kind, message: e.to_string(), retry_after_s });
        }
    };
    match host::host().block_on(ai::analyze(provider.as_ref(), &summary)) {
        Ok(answer) => {
            let json = serde_json::to_string(&answer)?;
            host::host().with_store(|s| Ok(s.ai_cache_put(&key, &json)?))?;
            Ok(AiOutcomeDto::Answer(answer_dto(answer, false, acc_core::store::laps::now_utc(), &key)))
        }
        Err(e) => {
            tracing::warn!("AI analysis failed: {e}");
            let (kind, retry_after_s) = failure(&e);
            Ok(AiOutcomeDto::Failed { kind, message: e.to_string(), retry_after_s })
        }
    }
}

/// Free-form question about the lap, with the same summary as context.
pub fn ai_ask(lap_id: i64, reference_id: Option<i64>, question: String) -> anyhow::Result<AiTextOutcomeDto> {
    anyhow::ensure!(!question.trim().is_empty(), "the question is empty");
    let (_, summary) = summary(lap_id, reference_id)?;
    let provider = match provider()? {
        Ok(p) => p,
        Err(e) => {
            let (kind, retry_after_s) = failure(&e);
            return Ok(AiTextOutcomeDto::Failed { kind, message: e.to_string(), retry_after_s });
        }
    };
    Ok(match host::host().block_on(ai::ask(provider.as_ref(), &summary, question.trim())) {
        Ok(text) => AiTextOutcomeDto::Answer(text),
        Err(e) => {
            let (kind, retry_after_s) = failure(&e);
            AiTextOutcomeDto::Failed { kind, message: e.to_string(), retry_after_s }
        }
    })
}
