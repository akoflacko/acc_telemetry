// End-to-end check against a running bridge (skipped unless ACC_BRIDGE_URL is set):
//   cargo run -p acc-bridge -- --mock --port 9100 &
//   ACC_BRIDGE_URL=ws://127.0.0.1:9100/ flutter test test/bridge_e2e_test.dart
import 'dart:io';

import 'package:acc_dashboard/src/feature/telemetry/data/telemetry_datasource.dart';
import 'package:acc_dashboard/src/feature/telemetry/data/telemetry_repository.dart';
import 'package:acc_dashboard/src/feature/telemetry/domain/telemetry.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final url = Platform.environment['ACC_BRIDGE_URL'];

  test(
    'streams decoded telemetry from the bridge',
    () async {
      final repository = TelemetryRepositoryImpl(WsTelemetryDataSource());
      final events = <TelemetryEvent>[];
      final sub = repository.events.listen(events.add);
      repository.connect(Uri.parse(url!));
      // Longer than the heartbeat interval + timeout: the link must survive
      // on the bridge's pong answers alone.
      await Future<void>.delayed(const Duration(seconds: 6));
      await sub.cancel();

      expect(repository.linkState, const LinkState.connected());
      expect(events.whereType<BridgeEvent>(), isNotEmpty, reason: 'status is sent on connect');
      final physics = events.whereType<PhysicsEvent>().length;
      final graphics = events.whereType<GraphicsEvent>().length;
      final bridge = events.whereType<BridgeEvent>().first.info;
      if (bridge.state == BridgeState.live) {
        expect(events.whereType<SessionEvent>(), isNotEmpty, reason: 'static info is sent on connect');
        // 6 s at 30 Hz / 10 Hz, with slack for scheduling.
        expect(physics, inInclusiveRange(150, 190));
        expect(graphics, inInclusiveRange(50, 64));
      }
      await repository.close();
    },
    skip: url == null ? 'set ACC_BRIDGE_URL to run against a bridge' : false,
    timeout: const Timeout(Duration(seconds: 30)),
  );
}
