//! LLM providers: Gemini and any OpenAI-compatible chat API (`OpenRouter`,
//! Groq, a local Ollama, ...). Requests are only made when the user asks.

use std::future::Future;
use std::pin::Pin;
use std::sync::Once;
use std::time::Duration;

use serde::{Deserialize, Serialize};
use serde_json::{Value, json};

/// A boxed future, so providers can be used as `dyn LlmProvider`.
pub type BoxFuture<'a, T> = Pin<Box<dyn Future<Output = T> + Send + 'a>>;

/// One prompt.
#[derive(Debug, Clone, PartialEq, Serialize)]
pub struct LlmRequest {
    pub system: String,
    pub user: String,
    /// Ask for a JSON object as the answer.
    pub json: bool,
}

/// Provider failures, mapped to what the UI should say.
#[derive(Debug, Clone, PartialEq, thiserror::Error)]
pub enum AiError {
    #[error("no API key for {0}: add it in the settings")]
    NoApiKey(String),
    #[error("the network is not reachable: {0}")]
    Offline(String),
    #[error("the provider did not answer in time")]
    Timeout,
    #[error("rate limit reached{}", .retry_after_s.map(|s| format!(", retry in {s} s")).unwrap_or_default())]
    RateLimited { retry_after_s: Option<u64> },
    #[error("the API key was rejected ({0})")]
    Unauthorized(u16),
    #[error("provider error {status}: {message}")]
    Http { status: u16, message: String },
    #[error("unexpected answer: {0}")]
    InvalidResponse(String),
}

/// Which provider.
#[derive(Debug, Clone, Copy, PartialEq, Eq, Serialize, Deserialize)]
pub enum ProviderKind {
    Gemini,
    OpenAiCompatible,
}

impl ProviderKind {
    #[must_use]
    pub fn id(self) -> &'static str {
        match self {
            Self::Gemini => "gemini",
            Self::OpenAiCompatible => "openai",
        }
    }

    #[must_use]
    pub fn from_id(id: &str) -> Self {
        if id == "openai" { Self::OpenAiCompatible } else { Self::Gemini }
    }

    /// Default model.
    #[must_use]
    pub fn default_model(self) -> &'static str {
        match self {
            Self::Gemini => "gemini-2.5-flash",
            Self::OpenAiCompatible => "openai/gpt-4o-mini",
        }
    }

    /// Default base URL.
    #[must_use]
    pub fn default_base_url(self) -> &'static str {
        match self {
            Self::Gemini => "https://generativelanguage.googleapis.com",
            Self::OpenAiCompatible => "https://openrouter.ai/api/v1",
        }
    }
}

/// A language model behind an HTTP API.
pub trait LlmProvider: Send + Sync {
    /// Provider id for caches and logs (`gemini`, `openai`).
    fn id(&self) -> &str;
    fn model(&self) -> &str;
    /// Sends one prompt, returns the text of the answer.
    fn complete<'a>(&'a self, request: &'a LlmRequest) -> BoxFuture<'a, Result<String, AiError>>;
}

fn client() -> reqwest::Client {
    static PROVIDER: Once = Once::new();
    PROVIDER.call_once(|| {
        // ring, not aws-lc-rs: it builds on Windows without cmake/NASM. Its
        // deprecation is about post-quantum key exchange, which plain HTTPS
        // API calls do not need. Another crate may have installed a provider
        // already; either is fine.
        #[allow(deprecated)]
        let _ = rustls::crypto::ring::default_provider().install_default();
    });
    reqwest::Client::builder()
        .connect_timeout(Duration::from_secs(10))
        .timeout(Duration::from_secs(90))
        .build()
        .unwrap_or_default()
}

fn map_send_error(e: &reqwest::Error) -> AiError {
    if e.is_timeout() { AiError::Timeout } else { AiError::Offline(e.to_string()) }
}

async fn post(request: reqwest::RequestBuilder, body: Value) -> Result<Value, AiError> {
    let response = request
        .header("content-type", "application/json")
        .body(body.to_string())
        .send()
        .await
        .map_err(|e| map_send_error(&e))?;
    let status = response.status().as_u16();
    let retry_after = response
        .headers()
        .get("retry-after")
        .and_then(|v| v.to_str().ok())
        .and_then(|v| v.trim().parse::<u64>().ok());
    let text = response.text().await.map_err(|e| map_send_error(&e))?;
    match status {
        200..=299 => {
            serde_json::from_str(&text).map_err(|e| AiError::InvalidResponse(format!("not JSON: {e}")))
        }
        429 => Err(AiError::RateLimited { retry_after_s: retry_after }),
        401 | 403 => Err(AiError::Unauthorized(status)),
        _ => {
            let message = serde_json::from_str::<Value>(&text)
                .ok()
                .and_then(|v| v.pointer("/error/message").and_then(Value::as_str).map(str::to_owned))
                .unwrap_or_else(|| text.chars().take(300).collect());
            Err(AiError::Http { status, message })
        }
    }
}

/// Google Gemini (`generateContent`).
#[derive(Debug, Clone)]
pub struct Gemini {
    pub base_url: String,
    pub model: String,
    pub api_key: String,
}

impl LlmProvider for Gemini {
    fn id(&self) -> &'static str {
        "gemini"
    }

    fn model(&self) -> &str {
        &self.model
    }

    fn complete<'a>(&'a self, request: &'a LlmRequest) -> BoxFuture<'a, Result<String, AiError>> {
        Box::pin(async move {
            let url = format!(
                "{}/v1beta/models/{}:generateContent",
                self.base_url.trim_end_matches('/'),
                self.model
            );
            let mut config = json!({ "temperature": 0.3 });
            if request.json {
                config["responseMimeType"] = json!("application/json");
            }
            let body = json!({
                "systemInstruction": { "parts": [{ "text": request.system }] },
                "contents": [{ "role": "user", "parts": [{ "text": request.user }] }],
                "generationConfig": config,
            });
            let value = post(client().post(url).header("x-goog-api-key", &self.api_key), body).await?;
            value
                .pointer("/candidates/0/content/parts")
                .and_then(Value::as_array)
                .map(|parts| {
                    parts.iter().filter_map(|p| p.get("text").and_then(Value::as_str)).collect::<String>()
                })
                .filter(|t| !t.is_empty())
                .ok_or_else(|| {
                    let reason = value
                        .pointer("/candidates/0/finishReason")
                        .and_then(Value::as_str)
                        .unwrap_or("no text");
                    AiError::InvalidResponse(format!("empty answer ({reason})"))
                })
        })
    }
}

/// Any OpenAI-compatible `/chat/completions` endpoint.
#[derive(Debug, Clone)]
pub struct OpenAiCompatible {
    pub base_url: String,
    pub model: String,
    /// Empty for servers without authentication (a local Ollama).
    pub api_key: String,
}

impl LlmProvider for OpenAiCompatible {
    fn id(&self) -> &'static str {
        "openai"
    }

    fn model(&self) -> &str {
        &self.model
    }

    fn complete<'a>(&'a self, request: &'a LlmRequest) -> BoxFuture<'a, Result<String, AiError>> {
        Box::pin(async move {
            let url = format!("{}/chat/completions", self.base_url.trim_end_matches('/'));
            let mut body = json!({
                "model": self.model,
                "temperature": 0.3,
                "messages": [
                    { "role": "system", "content": request.system },
                    { "role": "user", "content": request.user },
                ],
            });
            if request.json {
                body["response_format"] = json!({ "type": "json_object" });
            }
            let mut http = client().post(url);
            if !self.api_key.is_empty() {
                http = http.bearer_auth(&self.api_key);
            }
            let value = post(http, body).await?;
            value
                .pointer("/choices/0/message/content")
                .and_then(Value::as_str)
                .filter(|t| !t.is_empty())
                .map(str::to_owned)
                .ok_or_else(|| AiError::InvalidResponse("empty answer".into()))
        })
    }
}
