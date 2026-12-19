import 'dart:async';

import 'package:acc_dashboard/src/feature/connection/data/connection_settings_datasource.dart';
import 'package:acc_dashboard/src/feature/connection/data/connection_settings_repository.dart';
import 'package:acc_dashboard/src/feature/telemetry/data/telemetry_repository.dart';
import 'package:acc_dashboard/src/feature/telemetry/domain/telemetry.dart';
import 'package:acc_dashboard/src/feature/telemetry/service/telemetry_service.dart';

/// A telemetry repository driven by the test.
final class FakeTelemetryRepository implements TelemetryRepository {
  final eventsController = StreamController<TelemetryEvent>.broadcast(sync: true);
  final linkController = StreamController<LinkState>.broadcast(sync: true);
  final connected = <Uri>[];
  int disconnects = 0;
  int suspends = 0;
  int resumes = 0;

  @override
  LinkState linkState = const LinkState.idle();

  void emit(TelemetryEvent e) => eventsController.add(e);

  void setLink(LinkState s) {
    linkState = s;
    linkController.add(s);
  }

  @override
  Stream<TelemetryEvent> get events => eventsController.stream;

  @override
  Stream<LinkState> get link => linkController.stream;

  @override
  void connect(Uri url) => connected.add(url);

  @override
  Future<void> disconnect() async => disconnects++;

  @override
  void suspend() => suspends++;

  @override
  void resume() => resumes++;

  @override
  Future<void> close() async {
    await eventsController.close();
    await linkController.close();
  }
}

({TelemetryService service, FakeTelemetryRepository telemetry, MemoryConnectionSettingsDataSource storage})
makeService() {
  final telemetry = FakeTelemetryRepository();
  final storage = MemoryConnectionSettingsDataSource();
  final service = TelemetryService(telemetry: telemetry, settings: ConnectionSettingsRepositoryImpl(storage));
  return (service: service, telemetry: telemetry, storage: storage);
}
