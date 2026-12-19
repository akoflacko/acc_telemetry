import 'package:acc_desktop/src/feature/engine/controller/engine_controller.dart';
import 'package:acc_desktop/src/feature/engine/domain/engine.dart';
import 'package:acc_desktop/src/feature/settings/controller/settings_controller.dart';
import 'package:acc_desktop/src/rust/api/engine.dart' as rust;
import 'package:control/control.dart';
import 'package:flutter_test/flutter_test.dart';

import 'fakes.dart';

Future<void> idle(Controller c) async {
  while (c.isProcessing) {
    await Future<void>.delayed(Duration.zero);
  }
}

void main() {
  group('EngineController', () {
    test('starts with saved settings and follows status and live data', () async {
      final f = makeService();
      f.settings.value = const rust.EngineSettings(wsPort: 9200, mock: true);
      final c = EngineController(service: f.service)..start();
      await idle(c);
      expect(f.engine.starts.single, (wsPort: 9200, mock: true));
      expect(c.state.status.state, EngineState.starting);

      f.engine.statusController.add(statusDto(state: rust.BridgeStateDto.live, port: 9200, phones: 1));
      f.engine.liveController.add(liveDto());
      expect(c.state.status.phoneClients, 1);
      expect(c.state.live?.rpm, 7000);

      // Leaving live drops stale live values.
      f.engine.statusController.add(statusDto(state: rust.BridgeStateDto.notLive, port: 9200));
      expect(c.state.live, isNull);

      c.stop();
      await idle(c);
      expect(f.engine.stops, 1);
      expect(c.state.status.isRunning, isFalse);
      c.dispose();
    });

    test('a failed start is shown', () async {
      final f = makeService();
      f.engine.failStartWith = Exception('cannot listen on 0.0.0.0:9100');
      final c = EngineController(service: f.service)..start();
      await idle(c);
      expect(c.state.error, contains('cannot listen'));
      c.dispose();
    });

    test('double click on start is dropped', () async {
      final f = makeService();
      final c = EngineController(service: f.service)
        ..start()
        ..start();
      await idle(c);
      expect(f.engine.starts, hasLength(1));
      c.dispose();
    });
  });

  group('SettingsController', () {
    test('loads, validates, saves and restarts the engine', () async {
      final f = makeService();
      final c = SettingsController(service: f.service)..load();
      await idle(c);
      expect(c.state, const SettingsState.ready(EngineSettings()));

      c.apply(const EngineSettings(wsPort: 70000));
      await idle(c);
      expect((c.state as SettingsReady).error, contains('Port'));
      expect(f.settings.saves, 0);

      c.apply(const EngineSettings(wsPort: 9300, mock: true));
      await idle(c);
      expect(c.state, const SettingsState.ready(EngineSettings(wsPort: 9300, mock: true), saved: true));
      expect(f.settings.value, const rust.EngineSettings(wsPort: 9300, mock: true));
      expect(f.engine.starts.single, (wsPort: 9300, mock: true));
      c.dispose();
    });

    test('a failed restart keeps the input and shows the error', () async {
      final f = makeService();
      f.engine.failStartWith = Exception('port busy');
      final c = SettingsController(service: f.service)
        ..load()
        ..apply(const EngineSettings(wsPort: 9400));
      await idle(c);
      final state = c.state as SettingsReady;
      expect(state.settings.wsPort, 9400);
      expect(state.error, contains('port busy'));
      c.dispose();
    });
  });
}
