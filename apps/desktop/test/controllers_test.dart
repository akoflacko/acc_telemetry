import 'package:acc_desktop/src/feature/ai/controller/ai_controller.dart';
import 'package:acc_desktop/src/feature/engine/controller/engine_controller.dart';
import 'package:acc_desktop/src/feature/engine/domain/engine.dart';
import 'package:acc_desktop/src/feature/history/controller/history_controller.dart';
import 'package:acc_desktop/src/feature/laps/controller/home_controller.dart';
import 'package:acc_desktop/src/feature/laps/controller/track_controller.dart';
import 'package:acc_desktop/src/feature/settings/controller/settings_controller.dart';
import 'package:acc_desktop/src/rust/api/ai.dart' as rust;
import 'package:acc_desktop/src/rust/api/engine.dart' as rust;
import 'package:acc_desktop/src/rust/api/laps.dart' as rust;
import 'package:acc_desktop/src/rust/api/settings.dart' as rust;
import 'package:acc_shared/acc_shared.dart';
import 'package:control/control.dart';
import 'package:flutter_test/flutter_test.dart';

import 'fakes.dart';

Future<void> idle(Controller c) async {
  for (var i = 0; i < 100 && c.isProcessing; i++) {
    await Future<void>.delayed(Duration.zero);
  }
  await Future<void>.delayed(Duration.zero);
}

SettingsController settingsController(Fakes f) =>
    SettingsController(engine: f.deps.engineService, preferences: f.deps.preferencesService, laps: f.deps.lapsService);

void main() {
  group('EngineController', () {
    test('starts with saved settings and follows status and live data', () async {
      final f = makeFakes();
      f.settings.value = const rust.EngineSettings(wsPort: 9200, mock: true, recordRateHz: 50);
      final c = EngineController(service: f.deps.engineService)..start();
      await idle(c);
      expect(f.engine.starts.single, (wsPort: 9200, mock: true, rate: 50));
      f.engine.statusController.add(statusDto(state: rust.BridgeStateDto.live, port: 9200, phones: 1));
      f.engine.liveController.add(liveDto());
      expect(c.state.status.phoneClients, 1);
      expect(c.state.live?.rpm, 7000);
      f.engine.statusController.add(statusDto(state: rust.BridgeStateDto.notLive, port: 9200));
      expect(c.state.live, isNull);
      c.stop();
      await idle(c);
      expect(f.engine.stops, 1);
      c.dispose();
    });

    test('a failed start is shown and a double click is dropped', () async {
      final f = makeFakes();
      f.engine.failStartWith = Exception('cannot listen on 0.0.0.0:9100');
      final c = EngineController(service: f.deps.engineService)
        ..start()
        ..start();
      await idle(c);
      expect(c.state.error, contains('cannot listen'));
      expect(f.engine.starts, hasLength(1));
      c.dispose();
    });
  });

  group('HomeController', () {
    test('loads the overview of the current pair and reloads on a saved lap', () async {
      final f = makeFakes();
      final c = HomeController(service: f.deps.lapsService)..load();
      await idle(c);
      expect(c.state.pair, const TrackCar(track: 'monza', carModel: 'porsche_992_gt3_r'));
      expect(c.state.overview!.bestLap!.id, 2);
      expect(c.state.overview!.gapToTheoretical, const Duration(milliseconds: 200));
      f.laps.eventsController.add(
        const rust.LapEventDto.lapSaved(lapId: 4, lapNumber: 4, lapTimeMs: 107500, clean: true, isBest: true),
      );
      expect(c.state.lastEvent, isA<LapEventLapSaved>());
      await idle(c);
      c.dispose();
    });

    test('no laps yet', () async {
      final f = makeFakes();
      f.laps.rows.clear();
      final c = HomeController(service: f.deps.lapsService)..load();
      await idle(c);
      expect((c.state.pair, c.state.overview, c.state.loading), (null, null, false));
      c.dispose();
    });
  });

  group('TrackController', () {
    test('analyses the newest complete lap against the configured reference', () async {
      final f = makeFakes();
      final c = TrackController(service: f.deps.lapsService)..load();
      await idle(c);
      expect(c.state.lapId, 3);
      expect(f.laps.analyzed.single, (3, null));
      expect(c.state.analysis!.reference.id, 2);
      expect(c.state.references.map((l) => l.id), [3, 2]);

      c
        ..selectSegment(0)
        ..selectReference(3)
        ..selectLap(1);
      await idle(c);
      expect(f.laps.analyzed.last, (1, 3));
      expect(c.state.segment?.name, 'Variante del Rettifilo', reason: 'selection survives a new analysis');
      c.selectSegment(0);
      await idle(c);
      expect(c.state.selectedSegment, isNull, reason: 'clicking the selected segment clears it');
      c.dispose();
    });

    test('notes, export and import with a warning', () async {
      final f = makeFakes();
      final c = TrackController(service: f.deps.lapsService)..load();
      await idle(c);
      c
        ..saveNotes(setupName: ' low df ', note: 'cold tyres')
        ..export('/tmp/lap')
        ..import('/tmp/ref.acclap');
      await idle(c);
      expect(f.laps.notes[3], ('low df', 'cold tyres'));
      expect(f.laps.exported.single, (3, '/tmp/lap.acclap'));
      expect(c.state.referenceId, 99);
      expect(c.state.notice, contains('ferrari'));
      expect(c.state.references.any((l) => l.imported), isTrue);
      c.import('/tmp/not-a-lap.txt');
      await idle(c);
      expect(c.state.error, contains('not an .acclap'));
      c.dispose();
    });
  });

  test('HistoryController: sessions, filters and progress', () async {
    final f = makeFakes();
    final c = HistoryController(service: f.deps.lapsService)..load();
    await idle(c);
    expect(c.state.visibleSessions, hasLength(1));
    expect(c.state.lapsOf(1), hasLength(3));
    expect(c.state.progress!.days, hasLength(2));
    c.setCleanOnly(true);
    await idle(c);
    expect(c.state.lapsOf(1), hasLength(2));
    c.setFilter(const TrackCar(track: 'spa', carModel: 'x'));
    await idle(c);
    expect(c.state.visibleSessions, isEmpty);
    c.dispose();
  });

  group('AiController', () {
    test('preview first, then the request; refresh skips the cache', () async {
      final f = makeFakes();
      final c = AiController(service: f.deps.aiService)
        ..target(3, null)
        ..preview();
      await idle(c);
      expect(f.ai.calls, ['preview'], reason: 'nothing is sent before confirmation');
      expect(c.state.preview!.user, contains('monza'));
      c.run();
      await idle(c);
      expect(f.ai.calls, ['preview', 'analyze']);
      expect(c.state.answer!.topLosses.single.segment, 'Variante del Rettifilo');
      expect(c.state.preview, isNull);
      c.run(refresh: true);
      await idle(c);
      expect(f.ai.calls.last, 'refresh');
      c.ask('Где теряю?');
      await idle(c);
      expect(c.state.questionAnswer, 'Тормозите позже.');
      c.target(4, null);
      await idle(c);
      expect(c.state.answer, isNull, reason: 'another lap resets the panel');
      c.dispose();
    });

    test('failures are typed', () async {
      final f = makeFakes();
      f.ai.outcome = rust.AiOutcomeDto.failed(
        kind: rust.AiFailureKind.rateLimited,
        message: 'rate limit',
        retryAfterS: BigInt.from(17),
      );
      final c = AiController(service: f.deps.aiService)
        ..target(3, null)
        ..run();
      await idle(c);
      expect(c.state.failure!.kind, AiFailureKind.rateLimited);
      expect(c.state.failure!.retryAfter, const Duration(seconds: 17));
      c.dispose();
    });
  });

  group('SettingsController', () {
    test('engine settings: validate, save, restart', () async {
      final f = makeFakes();
      final c = settingsController(f)..load();
      await idle(c);
      final ready = c.state as SettingsReady;
      expect(ready.engine, const EngineSettings());
      c.applyEngine(const EngineSettings(wsPort: 70000));
      await idle(c);
      expect((c.state as SettingsReady).error, contains('Порт'));
      c.applyEngine(const EngineSettings(wsPort: 9300, mock: true, recordRateHz: 60));
      await idle(c);
      expect((c.state as SettingsReady).saved, contains('перезапущен'));
      expect(f.settings.value, const rust.EngineSettings(wsPort: 9300, mock: true, recordRateHz: 60));
      expect(f.engine.starts.single, (wsPort: 9300, mock: true, rate: 60));
      c.dispose();
    });

    test('analysis and AI settings, keys stay out of Dart', () async {
      final f = makeFakes();
      final c = settingsController(f)..load();
      await idle(c);
      var s = c.state as SettingsReady;
      c.applyAnalysis(
        s.analysis.copyWith(
          track: 'monza',
          carModel: 'porsche_992_gt3_r',
          reference: const ReferenceChoice.lap(3),
          pressureLow: 25.8,
        ),
      );
      await idle(c);
      expect(f.settings.analysis.reference, const rust.ReferenceDto.lap(lapId: 3));
      expect(f.settings.analysis.pressureLow, 25.8);
      c.applyAnalysis(s.analysis.copyWith(pressureLow: 28));
      await idle(c);
      expect((c.state as SettingsReady).error, contains('Окно давления'));

      c.switchProvider(AiProvider.openAiCompatible);
      await idle(c);
      s = c.state as SettingsReady;
      expect((s.ai.provider, s.ai.baseUrl), (AiProvider.openAiCompatible, 'https://openrouter.ai/api/v1'));
      c.applyAi(s.ai.copyWith(model: 'llama3.1', baseUrl: 'http://localhost:11434/v1'));
      await idle(c);
      expect(f.settings.models['openai'], ('llama3.1', 'http://localhost:11434/v1'));
      c.applyAi(s.ai.copyWith(baseUrl: 'ftp://nope'));
      await idle(c);
      expect((c.state as SettingsReady).error, contains('http'));

      c.setApiKey('  sk-test  ');
      await idle(c);
      expect(f.settings.keys['openai'], 'sk-test');
      expect((c.state as SettingsReady).ai.hasKey, isTrue);
      c.clearApiKey();
      await idle(c);
      expect((c.state as SettingsReady).ai.hasKey, isFalse);
      c.switchProvider(AiProvider.gemini);
      await idle(c);
      expect((c.state as SettingsReady).ai.model, 'gemini-2.5-flash', reason: 'each provider keeps its settings');
      c.dispose();
    });
  });
}
