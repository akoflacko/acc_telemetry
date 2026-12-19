import 'package:acc_dashboard/src/app/dependencies.dart';
import 'package:acc_dashboard/src/core/palette.dart';
import 'package:acc_dashboard/src/feature/connection/widget/connection_screen.dart';
import 'package:acc_dashboard/src/feature/telemetry/widget/dashboard_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'fakes.dart';

void main() {
  setUp(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMessageHandler(
      'dev.flutter.pigeon.wakelock_plus_platform_interface.WakelockPlusApi.toggle',
      (message) async => const StandardMessageCodec().encodeMessage(<Object?>[]),
    );
  });

  testWidgets('scanning the bridge QR code connects and opens the dashboard', (tester) async {
    final s = makeService();
    var scans = 0;
    await tester.pumpWidget(
      DependenciesScope(
        dependencies: Dependencies(telemetryService: s.service),
        child: MaterialApp(
          theme: darkTheme(),
          home: ConnectionScreen(
            scan: (_) async {
              scans++;
              return 'ws://192.168.1.20:9100/';
            },
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('scan')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(scans, 1);
    expect(s.telemetry.connected.single.toString(), 'ws://192.168.1.20:9100/');
    expect(find.byType(DashboardScreen), findsOneWidget);
  });

  testWidgets('a cancelled scan changes nothing', (tester) async {
    final s = makeService();
    await tester.pumpWidget(
      DependenciesScope(
        dependencies: Dependencies(telemetryService: s.service),
        child: MaterialApp(home: ConnectionScreen(scan: (_) async => null)),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('scan')));
    await tester.pumpAndSettle();
    expect(s.telemetry.connected, isEmpty);
    expect(find.byType(DashboardScreen), findsNothing);
  });
}
