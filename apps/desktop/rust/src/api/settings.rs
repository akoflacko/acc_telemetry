//! Analysis and AI settings (non-secret, in `SQLite`), and API keys (OS keyring).

#![allow(clippy::missing_errors_doc)]

use acc_core::acclap::ReferenceChoice;
use acc_core::ai::ProviderKind;
use acc_core::ai::secrets::{self, Keyring, SecretStore as _};
use acc_core::analysis::{DEFAULT_GRID_POINTS, PressureWindow};

use crate::host;

/// Which lap is the reference.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum ReferenceDto {
    /// Own best lap of the track + car.
    Best,
    /// A specific lap.
    Lap { lap_id: i64 },
}

/// Analysis settings.
#[derive(Debug, Clone, PartialEq)]
pub struct AnalysisSettingsDto {
    /// Selected track; `None` = the last session's.
    pub track: Option<String>,
    /// Selected car; `None` = the last session's.
    pub car_model: Option<String>,
    pub reference: ReferenceDto,
    /// Hot pressure window, psi.
    pub pressure_low: f32,
    pub pressure_high: f32,
    /// Resampling grid points.
    pub grid_points: u32,
}

/// AI provider settings. The key itself never leaves Rust.
#[derive(Debug, Clone, PartialEq)]
pub struct AiSettingsDto {
    /// `gemini` or `openai`
    pub provider: String,
    pub model: String,
    pub base_url: String,
    /// Whether a key is stored for the provider.
    pub has_key: bool,
}

const TRACK: &str = "analysis.track";
const CAR: &str = "analysis.car";
const REFERENCE: &str = "analysis.reference";
const P_LOW: &str = "analysis.pressure_low";
const P_HIGH: &str = "analysis.pressure_high";
const GRID: &str = "analysis.grid_points";
const AI_PROVIDER: &str = "ai.provider";

fn ai_key(provider: ProviderKind, what: &str) -> String {
    format!("ai.{}.{what}", provider.id())
}

pub(crate) fn reference_choice(r: ReferenceDto) -> ReferenceChoice {
    match r {
        ReferenceDto::Best => ReferenceChoice::Best,
        ReferenceDto::Lap { lap_id } => ReferenceChoice::Lap(lap_id),
    }
}

pub fn load_analysis_settings() -> anyhow::Result<AnalysisSettingsDto> {
    let h = host::host();
    let parse_f = |k: &str, d: f32| -> anyhow::Result<f32> {
        Ok(h.setting(k)?.and_then(|v| v.parse().ok()).unwrap_or(d))
    };
    let window = PressureWindow::default();
    Ok(AnalysisSettingsDto {
        track: h.setting(TRACK)?.filter(|s| !s.is_empty()),
        car_model: h.setting(CAR)?.filter(|s| !s.is_empty()),
        reference: match ReferenceChoice::from_setting(&h.setting(REFERENCE)?.unwrap_or_default()) {
            ReferenceChoice::Best => ReferenceDto::Best,
            ReferenceChoice::Lap(lap_id) => ReferenceDto::Lap { lap_id },
        },
        pressure_low: parse_f(P_LOW, window.low)?,
        pressure_high: parse_f(P_HIGH, window.high)?,
        grid_points: h.setting(GRID)?.and_then(|v| v.parse().ok()).unwrap_or(DEFAULT_GRID_POINTS as u32),
    })
}

pub fn save_analysis_settings(settings: AnalysisSettingsDto) -> anyhow::Result<()> {
    anyhow::ensure!(
        settings.pressure_low < settings.pressure_high,
        "pressure window: low must be below high"
    );
    anyhow::ensure!((100..=20_000).contains(&settings.grid_points), "grid points: 100..20000");
    let h = host::host();
    h.set_setting(TRACK, settings.track.as_deref().unwrap_or(""))?;
    h.set_setting(CAR, settings.car_model.as_deref().unwrap_or(""))?;
    h.set_setting(REFERENCE, &reference_choice(settings.reference).to_setting())?;
    h.set_setting(P_LOW, &settings.pressure_low.to_string())?;
    h.set_setting(P_HIGH, &settings.pressure_high.to_string())?;
    h.set_setting(GRID, &settings.grid_points.to_string())?;
    Ok(())
}

pub(crate) fn provider_kind() -> anyhow::Result<ProviderKind> {
    Ok(ProviderKind::from_id(&host::host().setting(AI_PROVIDER)?.unwrap_or_default()))
}

pub fn load_ai_settings() -> anyhow::Result<AiSettingsDto> {
    let kind = provider_kind()?;
    let h = host::host();
    Ok(AiSettingsDto {
        provider: kind.id().to_owned(),
        model: h
            .setting(&ai_key(kind, "model"))?
            .filter(|s| !s.is_empty())
            .unwrap_or_else(|| kind.default_model().into()),
        base_url: h
            .setting(&ai_key(kind, "base_url"))?
            .filter(|s| !s.is_empty())
            .unwrap_or_else(|| kind.default_base_url().into()),
        has_key: Keyring.get(&secrets::api_key_name(kind.id())).ok().flatten().is_some(),
    })
}

/// Saves provider, model and base URL (per provider).
pub fn save_ai_settings(provider: String, model: String, base_url: String) -> anyhow::Result<()> {
    let kind = ProviderKind::from_id(&provider);
    let base = base_url.trim();
    anyhow::ensure!(
        base.starts_with("http://") || base.starts_with("https://"),
        "base URL must start with http:// or https://"
    );
    let h = host::host();
    h.set_setting(AI_PROVIDER, kind.id())?;
    h.set_setting(&ai_key(kind, "model"), model.trim())?;
    h.set_setting(&ai_key(kind, "base_url"), base)?;
    Ok(())
}

/// Stores the API key of `provider` in the OS keyring.
pub fn set_api_key(provider: String, key: String) -> anyhow::Result<()> {
    let key = key.trim();
    anyhow::ensure!(!key.is_empty(), "the key is empty");
    Keyring.set(&secrets::api_key_name(ProviderKind::from_id(&provider).id()), key)
}

pub fn clear_api_key(provider: String) -> anyhow::Result<()> {
    Keyring.delete(&secrets::api_key_name(ProviderKind::from_id(&provider).id()))
}

pub(crate) fn window() -> anyhow::Result<PressureWindow> {
    let s = load_analysis_settings()?;
    Ok(PressureWindow { low: s.pressure_low, high: s.pressure_high })
}

/// Makes `provider` the active one; its saved model and base URL (or the
/// defaults) apply.
pub fn select_ai_provider(provider: String) -> anyhow::Result<()> {
    host::host().set_setting(AI_PROVIDER, ProviderKind::from_id(&provider).id())
}
