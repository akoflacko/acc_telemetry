// ignore_for_file: close_sinks

import 'dart:async';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:acc_desktop/src/app/dependencies.dart';
import 'package:acc_desktop/src/feature/ai/data/ai_datasource.dart';
import 'package:acc_desktop/src/feature/engine/data/engine_datasource.dart';
import 'package:acc_desktop/src/feature/laps/data/laps_datasource.dart';
import 'package:acc_desktop/src/feature/settings/data/settings_datasource.dart';
import 'package:acc_desktop/src/rust/api/ai.dart' as rust;
import 'package:acc_desktop/src/rust/api/analysis.dart' as rust;
import 'package:acc_desktop/src/rust/api/engine.dart' as rust;
import 'package:acc_desktop/src/rust/api/game.dart' as rust;
import 'package:acc_desktop/src/rust/api/laps.dart' as rust;
import 'package:acc_desktop/src/rust/api/settings.dart' as rust;
import 'package:flutter_rust_bridge/flutter_rust_bridge_for_generated.dart' as frb;

rust.EngineStatusDto statusDto({
  rust.BridgeStateDto state = rust.BridgeStateDto.stopped,
  rust.AccStatusDto acc = rust.AccStatusDto.unknown,
  bool mock = false,
  int phones = 0,
  int port = 0,
  List<String> ips = const [],
  String message = '',
  String? error,
}) => rust.EngineStatusDto(
  state: state,
  accStatus: acc,
  mock: mock,
  phoneClients: phones,
  wsPort: port,
  localIps: ips,
  message: message,
  error: error,
);

rust.LiveTelemetryDto liveDto({int rpm = 7000, int gear = 4, String track = 'monza'}) => rust.LiveTelemetryDto(
  speedKmh: 187.5,
  rpm: rpm,
  gear: gear,
  gas: 1,
  brake: 0,
  fuel: 42.5,
  maxRpm: 7300,
  track: track,
  carModel: 'amr_v8_vantage_gt3',
  currentLapMs: 63412,
  lastLapMs: 108741,
  bestLapMs: 0,
  deltaMs: -431,
  position: 3,
  completedLaps: 12,
  x: 500,
  z: 0,
  heading: 1.7,
  shape: carShapeDto,
  lapClockMs: 63450,
);

const carShapeDto = rust.CarShapeDto(frontAxleM: 1.4, rearAxleM: 1.35, trackWidthM: 1.7);

/// A lap around an ellipse, like the map.
rust.TraceDto traceDto(double slow) => rust.TraceDto(
  timeMs: _series((p) => p * (108000 + slow)),
  x: _series((p) => 500 * math.cos(p * 2 * math.pi)),
  z: _series((p) => 300 * math.sin(p * 2 * math.pi)),
  heading: _series((p) => p * 2 * math.pi + math.pi / 2),
  headingMeasured: true,
  shape: carShapeDto,
);

final edgesDto = rust.TrackEdgesDto(
  leftX: _series((p) => 506 * math.cos(p * 2 * math.pi)),
  leftZ: _series((p) => 306 * math.sin(p * 2 * math.pi)),
  rightX: _series((p) => 494 * math.cos(p * 2 * math.pi)),
  rightZ: _series((p) => 294 * math.sin(p * 2 * math.pi)),
);

rust.LapDto lapDto({
  required int id,
  int lapNumber = 1,
  int? timeMs = 108000,
  bool clean = true,
  bool isBest = false,
  bool imported = false,
  String track = 'monza',
  String car = 'porsche_992_gt3_r',
  String? setup,
  String? note,
  int sessionId = 1,
}) => rust.LapDto(
  id: id,
  sessionId: sessionId,
  track: track,
  carModel: car,
  lapNumber: lapNumber,
  lapTimeMs: timeMs,
  sectorMs: Int32List.fromList(timeMs == null ? [] : [36000, 36000, timeMs - 72000]),
  valid: clean,
  complete: true,
  outLap: false,
  inLap: false,
  pit: false,
  isBest: isBest,
  imported: imported,
  airTemp: 22,
  roadTemp: 31,
  grip: 'Optimum',
  rain: 'None',
  setupName: setup,
  note: note,
  recordedAt: '2026-12-19T12:00:00.000Z',
  trackLengthM: 5793,
);

Float32List _series(double Function(double p) f, [int n = 201]) =>
    Float32List.fromList([for (var i = 0; i < n; i++) f(i / (n - 1))]);

rust.ChannelsDto channelsDto(double slow) => rust.ChannelsDto(
  timeMs: _series((p) => p * (108000 + slow)),
  speedKmh: _series((p) => 200 + 50 * math.sin(p * 20) - slow / 100),
  gas: _series((p) => p % 0.1 < 0.07 ? 1 : 0),
  brake: _series((p) => p % 0.1 >= 0.07 ? 0.8 : 0),
  steer: _series((p) => math.sin(p * 30) / 2),
  gear: _series((p) => 4),
  pressure: _series((p) => 26.5, 201 * 4),
  tyreTemp: _series((p) => 85, 201 * 4),
);

rust.MetricsDto metricsDto(double time) => rust.MetricsDto(
  timeMs: time,
  entrySpeedKmh: 250,
  exitSpeedKmh: 180,
  minSpeedKmh: 95,
  minSpeedPos: 0.1,
  brakeStartPos: 0.08,
  brakePeak: 0.9,
  brakeReleasePos: 0.1,
  fullThrottlePos: 0.12,
);

rust.LapAnalysisDto analysisDto(rust.LapDto lap, rust.LapDto reference) => rust.LapAnalysisDto(
  lap: lap,
  reference: reference,
  trackName: 'Autodromo Nazionale Monza',
  cornersProvisional: true,
  pos: _series((p) => p),
  deltaMs: _series((p) => p * 500),
  lapChannels: channelsDto(500),
  referenceChannels: channelsDto(0),
  mapX: _series((p) => 500 * math.cos(p * 2 * math.pi)),
  mapZ: _series((p) => 300 * math.sin(p * 2 * math.pi)),
  lapTrace: traceDto(500),
  referenceTrace: traceDto(0),
  edges: edgesDto,
  segments: [
    rust.SegmentDto(
      index: 0,
      name: 'Variante del Rettifilo',
      isCorner: true,
      start: 0.05,
      end: 0.15,
      deltaMs: 400,
      lap: metricsDto(9400),
      reference: metricsDto(9000),
    ),
    rust.SegmentDto(
      index: 1,
      name: 'Variante del Rettifilo → Curva Biassono',
      isCorner: false,
      start: 0.15,
      end: 0.05,
      deltaMs: 100,
      lap: metricsDto(99100),
      reference: metricsDto(99000),
    ),
  ],
  tyres: [
    for (final w in ['FL', 'FR', 'RL', 'RR'])
      rust.TyreDto(
        wheel: w,
        pressureMin: 26.1,
        pressureAvg: 26.6,
        pressureMax: 27.1,
        inWindow: 1,
        low: false,
        high: false,
        tempAvgC: 85,
        tempMaxC: 90,
      ),
  ],
  referenceTyres: const [],
  pressureLow: 26,
  pressureHigh: 27.5,
  trackLengthM: 5793,
);

/// An engine data source driven by the test.
final class FakeEngineDataSource implements EngineDataSource {
  final statusController = StreamController<rust.EngineStatusDto>.broadcast(sync: true);
  final liveController = StreamController<rust.LiveTelemetryDto>.broadcast(sync: true);
  final starts = <({int wsPort, bool mock, int rate})>[];
  int stops = 0;
  Object? failStartWith;

  @override
  Future<void> start({required int wsPort, required bool mock, required int recordRateHz}) async {
    starts.add((wsPort: wsPort, mock: mock, rate: recordRateHz));
    if (failStartWith case final error?) throw error;
    statusController.add(statusDto(state: rust.BridgeStateDto.starting, port: wsPort, mock: mock));
  }

  @override
  Future<void> stop() async {
    stops++;
    statusController.add(statusDto());
  }

  @override
  Stream<rust.EngineStatusDto> status() => statusController.stream;

  @override
  Stream<rust.LiveTelemetryDto> live() => liveController.stream;
}

final class FakeSettingsDataSource implements SettingsDataSource {
  rust.EngineSettings value = const rust.EngineSettings(wsPort: 9100, mock: false, recordRateHz: 100);
  rust.AnalysisSettingsDto analysis = const rust.AnalysisSettingsDto(
    reference: rust.ReferenceDto.best(),
    pressureLow: 26,
    pressureHigh: 27.5,
    gridPoints: 2000,
  );
  String provider = 'gemini';
  final models = <String, (String, String)>{
    'gemini': ('gemini-2.5-flash', 'https://generativelanguage.googleapis.com'),
    'openai': ('openai/gpt-4o-mini', 'https://openrouter.ai/api/v1'),
  };
  final keys = <String, String>{};
  int saves = 0;

  @override
  Future<rust.EngineSettings> load() async => value;

  @override
  Future<void> save(rust.EngineSettings settings) async {
    saves++;
    value = settings;
  }

  @override
  Future<rust.AnalysisSettingsDto> loadAnalysis() async => analysis;

  @override
  Future<void> saveAnalysis(rust.AnalysisSettingsDto settings) async => analysis = settings;

  @override
  Future<rust.AiSettingsDto> loadAi() async => rust.AiSettingsDto(
    provider: provider,
    model: models[provider]!.$1,
    baseUrl: models[provider]!.$2,
    hasKey: keys.containsKey(provider),
  );

  @override
  Future<void> saveAi({required String provider, required String model, required String baseUrl}) async {
    this.provider = provider;
    models[provider] = (model, baseUrl);
  }

  @override
  Future<void> selectAiProvider(String provider) async => this.provider = provider;

  @override
  Future<void> setApiKey(String provider, String key) async => keys[provider] = key;

  @override
  Future<void> clearApiKey(String provider) async => keys.remove(provider);

  String? gamePath;

  @override
  Future<rust.GameDirDto> gameDir() async =>
      rust.GameDirDto(path: gamePath ?? r'C:\Steam\ACC', custom: gamePath != null, tracks: 25);

  @override
  Future<rust.GameDirDto> setGameDir(String? path) {
    gamePath = path;
    return gameDir();
  }
}

/// Laps of one pair: 3 own laps (id 2 is the best) and an imported reference.
final class FakeLapsDataSource implements LapsDataSource {
  final eventsController = StreamController<rust.LapEventDto>.broadcast(sync: true);
  final rows = <rust.LapDto>[
    lapDto(id: 3, lapNumber: 3, timeMs: 108500),
    lapDto(id: 2, lapNumber: 2, timeMs: 107900, isBest: true),
    lapDto(id: 1, lapNumber: 1, timeMs: 115000, clean: false),
  ];
  final analyzed = <(int, int?)>[];
  final exported = <(int, String)>[];
  final notes = <int, (String?, String?)>{};

  @override
  Future<List<rust.TrackCarDto>> pairs() async =>
      rows.isEmpty ? [] : [const rust.TrackCarDto(track: 'monza', carModel: 'porsche_992_gt3_r')];

  @override
  Future<List<rust.SessionDto>> sessions(int limit) async => [
    if (rows.isNotEmpty)
      const rust.SessionDto(
        id: 1,
        startedAt: '2026-12-19T11:50:00.000Z',
        track: 'monza',
        carModel: 'porsche_992_gt3_r',
        sessionType: 'Practice',
        source: 'live',
      ),
  ];

  @override
  Future<List<rust.LapDto>> laps(rust.LapFilterDto f) async => [
    for (final l in rows)
      if ((f.track == null || l.track == f.track) &&
          (f.carModel == null || l.carModel == f.carModel) &&
          (!f.cleanOnly || l.valid) &&
          (!f.ownOnly || !l.imported) &&
          (f.sessionId == null || l.sessionId == f.sessionId))
        l,
  ];

  @override
  Future<void> setNotes(int lapId, String? setupName, String? note) async => notes[lapId] = (setupName, note);

  @override
  Future<void> delete(int lapId) async => rows.removeWhere((l) => l.id == lapId);

  @override
  Future<void> export(int lapId, String path) async => exported.add((lapId, path));

  @override
  Future<rust.ImportResultDto> import(String path, String track, String? carModel) async {
    if (!path.endsWith('.acclap')) throw Exception('not an .acclap file');
    rows.add(lapDto(id: 99, timeMs: 107000, imported: true, car: 'ferrari_296_gt3', sessionId: 9));
    return const rust.ImportResultDto(lapId: 99, warning: 'reference car ferrari_296_gt3 differs');
  }

  @override
  Stream<rust.LapEventDto> events() => eventsController.stream;

  @override
  Future<rust.OverviewDto> overview(String track, String carModel) async => rust.OverviewDto(
    track: track,
    carModel: carModel,
    trackName: 'Autodromo Nazionale Monza',
    bestLap: rows.firstWhere((l) => l.isBest),
    mapX: _series((p) => 500 * math.cos(p * 2 * math.pi)),
    mapZ: _series((p) => 300 * math.sin(p * 2 * math.pi)),
    bySectors: rust.TheoreticalDto(
      totalMs: 107700,
      partNames: const ['S1', 'S2', 'S3'],
      partMs: Float32List.fromList([35900, 35900, 35900]),
      partLapIds: frb.Int64List.fromList([2, 3, 2]),
    ),
    bySegments: null,
    lastSession: (await sessions(1)).first,
    lastSessionLaps: rows,
  );

  @override
  Future<rust.LapAnalysisDto> analyze(int lapId, int? referenceId) async {
    analyzed.add((lapId, referenceId));
    final lap = rows.firstWhere((l) => l.id == lapId);
    final reference = rows.firstWhere((l) => l.id == (referenceId ?? 2));
    return analysisDto(lap, reference);
  }

  final liveTracks = <String>[];

  @override
  Future<rust.LiveTrackDto> liveTrack(String track, String carModel) async {
    liveTracks.add(track);
    return rust.LiveTrackDto(edges: edgesDto, best: traceDto(0));
  }

  @override
  Future<rust.ProgressDto> progress(String track, String carModel) async => rust.ProgressDto(
    segmentNames: const ['Variante del Rettifilo', 'Variante del Rettifilo → Curva Biassono'],
    days: [
      rust.DayDto(day: '2026-12-18', bestLapMs: 109000, laps: 5, bestSegmentMs: Float32List.fromList([9500, 99500])),
      rust.DayDto(day: '2026-12-19', bestLapMs: 107900, laps: 3, bestSegmentMs: Float32List.fromList([9000, 98900])),
    ],
  );
}

final class FakeAiDataSource implements AiDataSource {
  final calls = <String>[];
  rust.AiOutcomeDto outcome = const rust.AiOutcomeDto.answer(
    rust.AiAnswerDto(
      summary: 'Теряете на торможениях.',
      topLosses: [rust.AiLossDto(segment: 'Variante del Rettifilo', timeLostS: 0.4, reason: 'Раннее торможение')],
      corners: [rust.AiAdviceDto(segment: 'Variante del Rettifilo', advice: 'Тормозите на 10 м позже')],
      fromCache: false,
      createdAt: '2026-12-19T12:00:00.000Z',
      provider: 'gemini',
      model: 'gemini-2.5-flash',
    ),
  );
  bool cached = false;

  @override
  Future<rust.AiPreviewDto> preview(int lapId, int? referenceId) async {
    calls.add('preview');
    return rust.AiPreviewDto(
      provider: 'gemini',
      model: 'gemini-2.5-flash',
      system: 'You are a race engineer',
      user: 'Lap data (JSON): {"track":"monza"}',
      cached: cached,
    );
  }

  @override
  Future<rust.AiOutcomeDto> analyze(int lapId, int? referenceId, {required bool refresh}) async {
    calls.add(refresh ? 'refresh' : 'analyze');
    return outcome;
  }

  @override
  Future<rust.AiTextOutcomeDto> ask(int lapId, int? referenceId, String question) async {
    calls.add('ask:$question');
    return const rust.AiTextOutcomeDto.answer('Тормозите позже.');
  }
}

/// Everything faked.
typedef Fakes = ({
  Dependencies deps,
  FakeEngineDataSource engine,
  FakeSettingsDataSource settings,
  FakeLapsDataSource laps,
  FakeAiDataSource ai,
});

Fakes makeFakes() {
  final engine = FakeEngineDataSource();
  final settings = FakeSettingsDataSource();
  final laps = FakeLapsDataSource();
  final ai = FakeAiDataSource();
  return (
    deps: Dependencies.wire(engine: engine, settings: settings, laps: laps, ai: ai),
    engine: engine,
    settings: settings,
    laps: laps,
    ai: ai,
  );
}
