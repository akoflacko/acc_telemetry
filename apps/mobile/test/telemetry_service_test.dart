import 'package:acc_dashboard/src/feature/connection/domain/server_address.dart';
import 'package:acc_dashboard/src/feature/telemetry/domain/dashboard.dart';
import 'package:acc_dashboard/src/feature/telemetry/domain/telemetry.dart';
import 'package:acc_dashboard/src/feature/telemetry/service/telemetry_service.dart';
import 'package:flutter_test/flutter_test.dart';

import 'fakes.dart';

void main() {
  test('connect remembers the address and connects to its URL', () async {
    final s = makeService();
    await s.service.connect(const ServerAddress(host: '10.0.0.5', port: 9200));
    expect(s.storage.value, (host: '10.0.0.5', port: 9200));
    expect(s.telemetry.connected.single, Uri.parse('ws://10.0.0.5:9200/'));
    expect(await s.service.lastAddress(), const ServerAddress(host: '10.0.0.5', port: 9200));
  });

  test('combines messages and derives fuel laps and shift light', () {
    final s = makeService();
    final updates = <Dashboard>[];
    s.service.updates.listen(updates.add);

    s.telemetry
      ..setLink(const LinkState.connected())
      ..emit(const TelemetryEvent.bridge(BridgeInfo(state: BridgeState.live)))
      ..emit(const TelemetryEvent.session(SessionInfo(maxRpm: 9000, maxFuel: 120)))
      ..emit(const TelemetryEvent.graphics(GraphicsSample(fuelPerLap: 2.5)))
      ..emit(const TelemetryEvent.physics(PhysicsSample(rpm: 4500, fuel: 30)));

    final d = s.service.current;
    expect(d.isLive, isTrue);
    expect(d.fuelLapsLeft, 12.0);
    expect(d.rpmRatio, 0.5);
    expect(d.shiftLight, ShiftLight.off);
    expect(updates, isNotEmpty);

    s.telemetry.emit(const TelemetryEvent.physics(PhysicsSample(rpm: 8200, fuel: 30)));
    expect(s.service.current.shiftLight, ShiftLight.approaching);
    s.telemetry.emit(const TelemetryEvent.physics(PhysicsSample(rpm: 8800, fuel: 30)));
    expect(s.service.current.shiftLight, ShiftLight.shift);
  });

  test('unknown consumption or max rpm yields no derived values', () {
    final d = TelemetryService.derive(const Dashboard(physics: PhysicsSample(rpm: 9000, fuel: 50)));
    expect(d.fuelLapsLeft, isNull);
    expect(d.rpmRatio, 0);
    expect(d.shiftLight, ShiftLight.off);
  });

  test('identical updates are not re-emitted', () {
    final s = makeService();
    var count = 0;
    s.service.updates.listen((_) => count++);
    s.telemetry
      ..emit(const TelemetryEvent.physics(PhysicsSample(rpm: 3000)))
      ..emit(const TelemetryEvent.physics(PhysicsSample(rpm: 3000)));
    expect(count, 1);
  });

  test('a new connection forgets the previous session', () async {
    final s = makeService();
    s.telemetry.emit(const TelemetryEvent.session(SessionInfo(track: 'spa', maxRpm: 8000)));
    expect(s.service.current.session, isNotNull);
    await s.service.connect(const ServerAddress(host: '10.0.0.6'));
    expect(s.service.current.session, isNull);
  });

  test('lifecycle is forwarded to the repository', () async {
    final s = makeService();
    s.service
      ..suspend()
      ..resume();
    await s.service.disconnect();
    expect((s.telemetry.suspends, s.telemetry.resumes, s.telemetry.disconnects), (1, 1, 1));
  });
}
