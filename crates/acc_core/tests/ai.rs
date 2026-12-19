//! AI requests against a mock HTTP server: request building, answer parsing,
#![allow(clippy::items_after_statements)]
//! the retry, provider errors, the summary contents and the cache.

use std::time::Duration;

use acc_core::ai::{
    self, AiError, AiSummary, Gemini, LlmProvider, OpenAiCompatible, PROMPT_VERSION, secrets, summary,
};
use acc_core::analysis::{self, LapInput, PressureWindow};
use acc_core::recorder::{Recorder, RecorderEvent};
use acc_core::session_log::{self, LogEntry};
use acc_core::store::{AiCacheKey, LapFilter, SessionSource, Store};
use serde_json::{Value, json};
use wiremock::matchers::{header, method, path};
use wiremock::{Mock, MockServer, Request, Respond, ResponseTemplate};

fn store() -> Store {
    let path = std::path::PathBuf::from(env!("CARGO_MANIFEST_DIR"))
        .join("../../fixtures/sessions/mock_session.acclog");
    let mut store = Store::in_memory().unwrap();
    let mut recorder = Recorder::new(10);
    let mut session = 0;
    for e in session_log::read(&path).unwrap() {
        match e {
            LogEntry::Static(s) => recorder.on_static(&s),
            LogEntry::Sample(p, g) => {
                for ev in recorder.push(&p, &g) {
                    match ev {
                        RecorderEvent::SessionStarted(m) => {
                            session = store.insert_session(&m, SessionSource::Mock).unwrap();
                        }
                        RecorderEvent::LapCompleted(l) => {
                            store.insert_lap(session, &l).unwrap();
                        }
                    }
                }
            }
        }
    }
    store
}

fn lap_summary(store: &Store) -> (i64, i64, AiSummary) {
    let best = store.best_lap("monza", "porsche_992_gt3_r").unwrap().unwrap();
    let lap = store
        .laps(&LapFilter { clean_only: true, ..LapFilter::default() })
        .unwrap()
        .into_iter()
        .find(|l| l.id != best.id)
        .unwrap();
    let a = analysis::analyze(
        &LapInput {
            id: lap.id,
            lap_time_ms: lap.lap_time_ms,
            samples: &store.lap_samples(lap.id).unwrap().unwrap(),
        },
        &LapInput {
            id: best.id,
            lap_time_ms: best.lap_time_ms,
            samples: &store.lap_samples(best.id).unwrap().unwrap(),
        },
        &analysis::track_config("monza"),
        PressureWindow::default(),
        2000,
    )
    .unwrap();
    (lap.id, best.id, summary::build(&lap, &best, &a, PressureWindow::default()))
}

fn valid_answer(s: &AiSummary) -> Value {
    let worst = s.segments.iter().max_by(|a, b| a.delta_s.total_cmp(&b.delta_s)).unwrap();
    json!({
        "summary": "Круг медленнее эталона в основном на торможениях.",
        "top_losses": [{ "segment": worst.name, "time_lost_s": worst.delta_s, "reason": "Раннее торможение." }],
        "corners": s.segments.iter().filter(|x| x.kind == "corner").map(|x| json!({ "segment": x.name, "advice": "Тормозите на 5 м позже." })).collect::<Vec<_>>(),
    })
}

fn gemini_body(text: &str) -> Value {
    json!({ "candidates": [{ "content": { "parts": [{ "text": text }], "role": "model" }, "finishReason": "STOP" }] })
}

fn openai_body(text: &str) -> Value {
    json!({ "choices": [{ "message": { "role": "assistant", "content": text } }] })
}

/// Answers with the given bodies in turn.
struct Sequence(std::sync::Mutex<Vec<ResponseTemplate>>);

impl Respond for Sequence {
    fn respond(&self, _: &Request) -> ResponseTemplate {
        let mut v = self.0.lock().unwrap();
        if v.len() > 1 { v.remove(0) } else { v[0].clone() }
    }
}

#[test]
fn summary_has_no_raw_samples() {
    let (_, _, s) = lap_summary(&store());
    let json = serde_json::to_value(&s).unwrap();
    let text = json.to_string();
    // 14 segments and 4 tyres; no long arrays (2000-point traces, samples).
    fn longest_array(v: &Value) -> usize {
        match v {
            Value::Array(a) => a.len().max(a.iter().map(longest_array).max().unwrap_or(0)),
            Value::Object(o) => o.values().map(longest_array).max().unwrap_or(0),
            _ => 0,
        }
    }
    assert!(longest_array(&json) <= 14, "{}", longest_array(&json));
    assert!(text.len() < 12_000, "summary is {} bytes", text.len());
    assert_eq!(s.segments.len(), 14);
    assert_eq!(s.tyres.len(), 4);
    assert_eq!((s.track.as_str(), s.car.as_str()), ("monza", "porsche_992_gt3_r"));
    assert!(s.delta_total_s > 0.0);
    let request = ai::analysis_request(&s);
    assert!(request.user.contains("\"top_losses\"") && request.json);
}

#[tokio::test]
async fn gemini_request_and_valid_answer() {
    let (_, _, s) = lap_summary(&store());
    let server = MockServer::start().await;
    Mock::given(method("POST"))
        .and(path("/v1beta/models/gemini-2.5-flash:generateContent"))
        .and(header("x-goog-api-key", "test-key"))
        .respond_with(ResponseTemplate::new(200).set_body_json(gemini_body(&valid_answer(&s).to_string())))
        .expect(1)
        .mount(&server)
        .await;
    let provider =
        Gemini { base_url: server.uri(), model: "gemini-2.5-flash".into(), api_key: "test-key".into() };
    let answer = ai::analyze(&provider, &s).await.unwrap();
    assert_eq!(answer.top_losses.len(), 1);
    assert_eq!(answer.corners.len(), 7);
    let sent: Value = serde_json::from_slice(&server.received_requests().await.unwrap()[0].body).unwrap();
    assert_eq!(sent["generationConfig"]["responseMimeType"], "application/json");
    assert!(sent["contents"][0]["parts"][0]["text"].as_str().unwrap().contains("Variante del Rettifilo"));
}

#[tokio::test]
async fn invalid_answer_is_retried_once() {
    let (_, _, s) = lap_summary(&store());
    let server = MockServer::start().await;
    let bad = openai_body("Sure! Here is my analysis: you were slow.");
    let good = openai_body(&format!("```json\n{}\n```", valid_answer(&s)));
    Mock::given(method("POST"))
        .and(path("/v1/chat/completions"))
        .respond_with(Sequence(std::sync::Mutex::new(vec![
            ResponseTemplate::new(200).set_body_json(bad),
            ResponseTemplate::new(200).set_body_json(good),
        ])))
        .expect(2)
        .mount(&server)
        .await;
    let provider =
        OpenAiCompatible { base_url: format!("{}/v1", server.uri()), model: "m".into(), api_key: "k".into() };
    let answer = ai::analyze(&provider, &s).await.unwrap();
    assert!(!answer.summary.is_empty());
    let requests = server.received_requests().await.unwrap();
    let retry: Value = serde_json::from_slice(&requests[1].body).unwrap();
    assert!(retry["messages"][1]["content"].as_str().unwrap().contains("rejected"));
    assert_eq!(requests[0].headers.get("authorization").unwrap(), "Bearer k");
}

#[tokio::test]
async fn invalid_twice_is_an_error() {
    let (_, _, s) = lap_summary(&store());
    let server = MockServer::start().await;
    let wrong_segment = json!({ "summary": "x", "top_losses": [{ "segment": "Nowhere", "time_lost_s": 1.0, "reason": "r" }], "corners": [] });
    Mock::given(method("POST"))
        .respond_with(ResponseTemplate::new(200).set_body_json(openai_body(&wrong_segment.to_string())))
        .expect(2)
        .mount(&server)
        .await;
    let provider = OpenAiCompatible { base_url: server.uri(), model: "m".into(), api_key: String::new() };
    let err = ai::analyze(&provider, &s).await.unwrap_err();
    assert!(matches!(&err, AiError::InvalidResponse(m) if m.contains("Nowhere")), "{err}");
}

#[tokio::test]
async fn rate_limit_auth_and_offline() {
    let (_, _, s) = lap_summary(&store());
    let server = MockServer::start().await;
    Mock::given(path("/v1beta/models/limited:generateContent"))
        .respond_with(ResponseTemplate::new(429).insert_header("retry-after", "17").set_body_string("{}"))
        .mount(&server)
        .await;
    Mock::given(path("/v1beta/models/denied:generateContent"))
        .respond_with(
            ResponseTemplate::new(403).set_body_json(json!({ "error": { "message": "API key not valid" } })),
        )
        .mount(&server)
        .await;
    let provider = |model: &str| Gemini { base_url: server.uri(), model: model.into(), api_key: "k".into() };
    assert_eq!(
        ai::analyze(&provider("limited"), &s).await.unwrap_err(),
        AiError::RateLimited { retry_after_s: Some(17) }
    );
    assert_eq!(ai::analyze(&provider("denied"), &s).await.unwrap_err(), AiError::Unauthorized(403));
    // Nothing listens on port 9 of localhost.
    let offline = Gemini { base_url: "http://127.0.0.1:9".into(), model: "m".into(), api_key: "k".into() };
    let err =
        tokio::time::timeout(Duration::from_secs(30), ai::analyze(&offline, &s)).await.unwrap().unwrap_err();
    assert!(matches!(err, AiError::Offline(_)), "{err:?}");
}

#[tokio::test]
async fn free_form_question() {
    let (_, _, s) = lap_summary(&store());
    let server = MockServer::start().await;
    Mock::given(method("POST"))
        .respond_with(ResponseTemplate::new(200).set_body_json(openai_body("Тормозите позже в Rettifilo.")))
        .mount(&server)
        .await;
    let provider = OpenAiCompatible { base_url: server.uri(), model: "m".into(), api_key: "k".into() };
    let answer = ai::ask(&provider, &s, "Где я теряю больше всего?").await.unwrap();
    assert!(answer.contains("Rettifilo"));
    let sent: Value = serde_json::from_slice(&server.received_requests().await.unwrap()[0].body).unwrap();
    assert!(sent.get("response_format").is_none());
    assert!(sent["messages"][1]["content"].as_str().unwrap().ends_with("Где я теряю больше всего?"));
    assert_eq!(provider.id(), "openai");
}

#[test]
fn cache_and_secrets() {
    let store = store();
    let (lap, reference, s) = lap_summary(&store);
    let key = AiCacheKey {
        lap_id: lap,
        reference_lap_id: reference,
        prompt_version: PROMPT_VERSION,
        provider: "gemini".into(),
        model: "gemini-2.5-flash".into(),
    };
    assert_eq!(store.ai_cached(&key).unwrap(), None);
    let answer = valid_answer(&s).to_string();
    store.ai_cache_put(&key, &answer).unwrap();
    assert_eq!(store.ai_cached(&key).unwrap().unwrap().0, answer);
    let other_model = AiCacheKey { model: "other".into(), ..key.clone() };
    assert_eq!(store.ai_cached(&other_model).unwrap(), None, "the cache key includes the model");
    store.ai_cache_put(&key, "{}").unwrap();
    assert_eq!(store.ai_cached(&key).unwrap().unwrap().0, "{}", "refresh replaces");

    let secrets = secrets::MemorySecrets::default();
    use acc_core::ai::secrets::SecretStore as _;
    let name = secrets::api_key_name("gemini");
    assert_eq!(secrets.get(&name).unwrap(), None);
    secrets.set(&name, "abc").unwrap();
    assert_eq!(secrets.get(&name).unwrap().as_deref(), Some("abc"));
    secrets.delete(&name).unwrap();
    assert_eq!(secrets.get(&name).unwrap(), None);
}

/// Uses the real OS credential store; run with `--ignored` on a desktop.
#[test]
#[ignore = "touches the OS credential store"]
fn os_keyring_roundtrip() {
    use acc_core::ai::secrets::SecretStore as _;
    let keyring = secrets::Keyring;
    let name = "api-key:test-roundtrip";
    keyring.set(name, "secret-value").unwrap();
    assert_eq!(keyring.get(name).unwrap().as_deref(), Some("secret-value"));
    keyring.delete(name).unwrap();
    assert_eq!(keyring.get(name).unwrap(), None);
}
