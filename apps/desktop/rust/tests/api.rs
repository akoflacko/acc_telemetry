//! The desktop API end to end over a real database filled from the mock
//! session fixture (no Dart involved).

use acc_core::recorder::{Recorder, RecorderEvent};
use acc_core::session_log::{self, LogEntry};
use acc_core::store::{SessionSource, Store};
use acc_desktop_api::api::ai::{AiFailureKind, AiOutcomeDto, ai_analyze, ai_preview};
use acc_desktop_api::api::analysis::{analyze_lap, overview, progress};
use acc_desktop_api::api::game::{live_track, set_game_dir};
use acc_desktop_api::api::laps::{
    LapFilterDto, export_lap, import_lap, list_laps, list_sessions, set_lap_notes, track_car_pairs,
};
use acc_desktop_api::api::settings::{
    AnalysisSettingsDto, ReferenceDto, load_ai_settings, load_analysis_settings, save_ai_settings,
    save_analysis_settings,
};
use acc_desktop_api::host;

fn fill(path: &std::path::Path) {
    let fixture = std::path::PathBuf::from(env!("CARGO_MANIFEST_DIR"))
        .join("../../../fixtures/sessions/mock_session.acclog");
    let mut store = Store::open(path).unwrap();
    let mut recorder = Recorder::new(10);
    let mut session = 0;
    for e in session_log::read(&fixture).unwrap() {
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
}

#[test]
fn desktop_api_over_recorded_laps() {
    let dir = tempfile::tempdir().unwrap();
    let db = dir.path().join("acc.sqlite");
    fill(&db);
    host::host().open_store(db.to_str().unwrap()).unwrap();

    let pairs = track_car_pairs().unwrap();
    assert_eq!(pairs.len(), 1);
    let (track, car) = (pairs[0].track.clone(), pairs[0].car_model.clone());
    assert_eq!(list_sessions(10).unwrap().len(), 1);
    let laps = list_laps(LapFilterDto { track: Some(track.clone()), ..LapFilterDto::default() }).unwrap();
    assert_eq!(laps.len(), 7);

    // Home.
    let o = overview(track.clone(), car.clone()).unwrap();
    let best = o.best_lap.clone().unwrap();
    assert!(best.is_best && best.valid);
    assert_eq!(o.map_x.len(), 1001);
    assert_eq!(o.track_name, "Autodromo Nazionale Monza");
    assert!(o.by_sectors.unwrap().total_ms <= best.lap_time_ms.unwrap() as f32 + 1.0);
    assert_eq!(o.by_segments.unwrap().part_names.len(), 14);
    assert_eq!(o.last_session_laps.len(), 7);

    // Track screen against the default reference (own best).
    let lap = laps
        .iter()
        .find(|l| l.valid && l.complete && !l.out_lap && !l.in_lap && !l.pit && !l.is_best)
        .unwrap();
    let a = analyze_lap(lap.id, None).unwrap();
    assert_eq!(a.reference.id, best.id);
    assert_eq!(a.pos.len(), 2001);
    assert_eq!(a.lap_channels.pressure.len(), 4 * 2001);
    assert_eq!(a.segments.len(), 14);
    assert!(!a.corners_provisional);
    assert!(a.lap_trace.heading_measured && a.lap_trace.heading.len() == 2001);
    assert!((a.lap_trace.shape.track_width_m - 1.7).abs() < 0.01);
    assert!(a.edges.is_none(), "simulated laps are not on the real track");
    let live = live_track(track.clone(), car.clone()).unwrap();
    assert_eq!(live.best.unwrap().x.len(), 2001);
    assert!(live.edges.is_none());
    assert!(set_game_dir(Some(dir.path().display().to_string())).is_err(), "not an ACC folder");
    assert!(!set_game_dir(None).unwrap().custom);
    let expected = (lap.lap_time_ms.unwrap() - best.lap_time_ms.unwrap()) as f32;
    assert!((a.delta_ms[2000] - expected).abs() < 5.0);

    // Settings: a specific reference lap and a coarser grid.
    let mut settings = load_analysis_settings().unwrap();
    assert_eq!(settings.reference, ReferenceDto::Best);
    settings =
        AnalysisSettingsDto { reference: ReferenceDto::Lap { lap_id: lap.id }, grid_points: 500, ..settings };
    save_analysis_settings(settings.clone()).unwrap();
    let self_ref = analyze_lap(lap.id, None).unwrap();
    assert_eq!(self_ref.reference.id, lap.id);
    assert_eq!(self_ref.pos.len(), 501);
    assert!(self_ref.delta_ms.iter().all(|d| d.abs() < 1e-3));
    assert!(
        save_analysis_settings(AnalysisSettingsDto { pressure_low: 28.0, pressure_high: 27.0, ..settings })
            .is_err()
    );

    // Notes, export, import.
    set_lap_notes(best.id, Some("low df".into()), Some("best so far".into())).unwrap();
    let file = dir.path().join("best.acclap");
    export_lap(best.id, file.to_str().unwrap().into()).unwrap();
    let imported =
        import_lap(file.to_str().unwrap().into(), track.clone(), Some("ferrari_296_gt3".into())).unwrap();
    import_lap(file.to_str().unwrap().into(), track.clone(), Some(car.clone())).unwrap();
    assert!(imported.warning.is_some());
    assert!(import_lap(file.to_str().unwrap().into(), "spa".into(), None).is_err());
    let o = overview(track.clone(), car.clone()).unwrap();
    assert_eq!(o.last_session_laps.len(), 7, "an import is not the last session");
    let own = list_laps(LapFilterDto { own_only: true, ..LapFilterDto::default() }).unwrap();
    assert_eq!(own.len(), 7, "imported laps are not own laps");
    let vs_import = analyze_lap(lap.id, Some(imported.lap_id)).unwrap();
    assert!(vs_import.reference.imported);

    // Progress.
    let p = progress(track, car).unwrap();
    assert_eq!(p.days.len(), 1);
    assert_eq!(p.days[0].laps, 3);

    // AI: preview shows what would be sent; without a key nothing is sent.
    save_ai_settings(
        "gemini".into(),
        "gemini-2.5-flash".into(),
        "https://generativelanguage.googleapis.com".into(),
    )
    .unwrap();
    let ai_settings = load_ai_settings().unwrap();
    assert_eq!((ai_settings.provider.as_str(), ai_settings.model.as_str()), ("gemini", "gemini-2.5-flash"));
    let preview = ai_preview(lap.id, Some(best.id)).unwrap();
    assert!(preview.user.contains("Variante della Roggia") && !preview.cached);
    if !ai_settings.has_key {
        match ai_analyze(lap.id, Some(best.id), false).unwrap() {
            AiOutcomeDto::Failed { kind, .. } => assert_eq!(kind, AiFailureKind::NoApiKey),
            AiOutcomeDto::Answer(_) => panic!("must not call the provider without a key"),
        }
    }
    assert!(save_ai_settings("openai".into(), "m".into(), "ftp://x".into()).is_err());
}
