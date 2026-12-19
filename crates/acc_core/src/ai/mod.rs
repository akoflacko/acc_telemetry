//! AI analysis on demand: the lap summary goes to a language model only when
//! the user presses the button, after they saw exactly what will be sent.
//! Answers are validated against a strict schema (one retry), cached per
//! (lap, reference, prompt version, provider, model).

pub mod provider;
pub mod response;
pub mod secrets;
pub mod summary;

pub use provider::{AiError, Gemini, LlmProvider, LlmRequest, OpenAiCompatible, ProviderKind};
pub use response::{AiAnalysis, CornerAdvice, Loss};
pub use summary::AiSummary;

/// Bumped whenever the prompt changes: cached answers of older prompts are
/// not reused.
pub const PROMPT_VERSION: i32 = 1;

const SYSTEM: &str = "You are a race engineer for Assetto Corsa Competizione. You get a summary of one lap \
compared with a reference lap: per corner and straight times, speeds, braking points (metres from the start \
line), full-throttle points, tyre pressures and conditions. Find where time is lost and give concrete, \
actionable driving advice. Base every statement on the numbers given; do not invent data. Answer in Russian.";

const SYSTEM_QUESTION: &str = "You are a race engineer for Assetto Corsa Competizione. Answer the driver's \
question using only the lap summary below (lap compared with a reference lap). Be concrete and brief. Answer \
in Russian.";

/// The request for an analysis of `summary` (also what the preview shows).
#[must_use]
pub fn analysis_request(summary: &AiSummary) -> LlmRequest {
    let data = serde_json::to_string_pretty(summary).unwrap_or_default();
    LlmRequest {
        system: SYSTEM.to_owned(),
        user: format!(
            "Lap data (JSON):\n{data}\n\nReply with ONE JSON object and nothing else, exactly in this format:\n{}\n\
             Rules: \"top_losses\" has the up to 3 segments with the biggest time loss, biggest first, \
             names copied exactly from the data; \"corners\" has one item per corner of the data.",
            response::SCHEMA
        ),
        json: true,
    }
}

/// The request for a free-form question about `summary`.
#[must_use]
pub fn question_request(summary: &AiSummary, question: &str) -> LlmRequest {
    let data = serde_json::to_string_pretty(summary).unwrap_or_default();
    LlmRequest {
        system: SYSTEM_QUESTION.to_owned(),
        user: format!("Lap data (JSON):\n{data}\n\nQuestion: {question}"),
        json: false,
    }
}

/// Runs the analysis: one request, and one retry when the answer does not
/// match the schema.
///
/// # Errors
/// Provider errors; [`AiError::InvalidResponse`] when both answers are invalid.
pub async fn analyze(provider: &dyn LlmProvider, summary: &AiSummary) -> Result<AiAnalysis, AiError> {
    let request = analysis_request(summary);
    let first = provider.complete(&request).await?;
    let problem = match response::parse(&first, summary) {
        Ok(answer) => return Ok(answer),
        Err(problem) => problem,
    };
    tracing::warn!("AI answer rejected ({problem}), retrying once");
    let retry = LlmRequest {
        user: format!(
            "{}\n\nYour previous answer was rejected: {problem}. Reply again with ONLY the JSON object in the required format.",
            request.user
        ),
        ..request
    };
    let second = provider.complete(&retry).await?;
    response::parse(&second, summary)
        .map_err(|p| AiError::InvalidResponse(format!("the answer did not match the format twice ({p})")))
}

/// Answers a free-form question about the lap.
///
/// # Errors
/// Provider errors.
pub async fn ask(provider: &dyn LlmProvider, summary: &AiSummary, question: &str) -> Result<String, AiError> {
    provider.complete(&question_request(summary, question)).await
}
