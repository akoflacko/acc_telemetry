// ignore_for_file: close_sinks
import 'dart:async';

import 'package:acc_desktop/src/feature/engine/data/engine_datasource.dart';
import 'package:acc_desktop/src/feature/engine/data/engine_repository.dart';
import 'package:acc_desktop/src/feature/engine/service/engine_service.dart';
import 'package:acc_desktop/src/feature/settings/data/settings_datasource.dart';
import 'package:acc_desktop/src/feature/settings/data/settings_repository.dart';
import 'package:acc_desktop/src/rust/api/engine.dart' as rust;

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
);

/// An engine data source driven by the test.
final class FakeEngineDataSource implements EngineDataSource {
  final statusController = StreamController<rust.EngineStatusDto>.broadcast(sync: true);
  final liveController = StreamController<rust.LiveTelemetryDto>.broadcast(sync: true);
  final starts = <({int wsPort, bool mock})>[];
  int stops = 0;
  Object? failStartWith;

  @override
  Future<void> start({required int wsPort, required bool mock}) async {
    starts.add((wsPort: wsPort, mock: mock));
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
  rust.EngineSettings value = const rust.EngineSettings(wsPort: 9100, mock: false);
  int saves = 0;

  @override
  Future<rust.EngineSettings> load() async => value;

  @override
  Future<void> save(rust.EngineSettings settings) async {
    saves++;
    value = settings;
  }
}

({EngineService service, FakeEngineDataSource engine, FakeSettingsDataSource settings}) makeService() {
  final engine = FakeEngineDataSource();
  final settings = FakeSettingsDataSource();
  return (
    service: EngineService(engine: EngineRepositoryImpl(engine), settings: SettingsRepositoryImpl(settings)),
    engine: engine,
    settings: settings,
  );
}
