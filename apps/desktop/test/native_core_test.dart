// Calls the real Rust core through flutter_rust_bridge (no fakes). Needs the
// library built for the host: `cargo build -p acc_desktop_api` (looked up in
// ../../target/debug). Skipped when it is missing.
import 'dart:io';

import 'package:acc_desktop/src/feature/engine/data/core_datasource.dart';
import 'package:acc_desktop/src/feature/engine/data/engine_datasource.dart';
import 'package:acc_desktop/src/feature/engine/data/engine_repository.dart';
import 'package:acc_desktop/src/feature/engine/domain/engine.dart';
import 'package:acc_desktop/src/feature/engine/service/engine_service.dart';
import 'package:acc_desktop/src/feature/laps/data/analysis_repository.dart';
import 'package:acc_desktop/src/feature/laps/data/laps_datasource.dart';
import 'package:acc_desktop/src/feature/laps/data/laps_repository.dart';
import 'package:acc_desktop/src/feature/laps/service/laps_service.dart';
import 'package:acc_desktop/src/feature/settings/data/settings_datasource.dart';
import 'package:acc_desktop/src/feature/settings/data/settings_repository.dart';
import 'package:flutter_test/flutter_test.dart';

String? _library() {
  final name = Platform.isWindows
      ? 'acc_desktop_api.dll'
      : Platform.isMacOS
      ? 'libacc_desktop_api.dylib'
      : 'libacc_desktop_api.so';
  final file = File('../../target/debug/$name');
  return file.existsSync() ? file.absolute.path : null;
}

void main() {
  final library = _library();

  test(
    'mock engine through FRB: settings persist, status and live data stream',
    () async {
      final dir = Directory.systemTemp.createTempSync('acc_desktop_test');
      addTearDown(() {
        try {
          dir.deleteSync(recursive: true);
        } on FileSystemException {
          // The core keeps the database open until the process ends, and
          // Windows does not delete open files.
          if (!Platform.isWindows) rethrow;
        }
      });
      await CoreDataSource.initialize(databasePath: '${dir.path}/acc.sqlite', libraryPath: library);

      final service = EngineService(
        engine: EngineRepositoryImpl(const FrbEngineDataSource()),
        settings: SettingsRepositoryImpl(const FrbSettingsDataSource()),
      );
      final laps = LapsService(
        laps: LapsRepositoryImpl(const FrbLapsDataSource()),
        analysis: AnalysisRepositoryImpl(const FrbLapsDataSource()),
        settings: SettingsRepositoryImpl(const FrbSettingsDataSource()),
      );
      expect(await laps.pairs(), isEmpty, reason: 'a fresh database');
      expect(await service.settings(), const EngineSettings());

      final live = service.live.firstWhere((l) => l.track.isNotEmpty);
      final status = service.status.firstWhere((s) => s.state == EngineState.live);
      await service.applySettings(const EngineSettings(wsPort: 39100, mock: true));
      expect(await service.settings(), const EngineSettings(wsPort: 39100, mock: true));

      final s = await status.timeout(const Duration(seconds: 5));
      expect((s.mock, s.wsPort), (true, 39100));
      final l = await live.timeout(const Duration(seconds: 5));
      expect(l.track, 'monza');
      expect(l.rpm, greaterThan(0));

      final stopped = service.status.firstWhere((s) => s.state == EngineState.stopped);
      await service.stop();
      await stopped.timeout(const Duration(seconds: 5));
    },
    skip: library == null ? 'build the core first: cargo build -p acc_desktop_api' : false,
  );
}
