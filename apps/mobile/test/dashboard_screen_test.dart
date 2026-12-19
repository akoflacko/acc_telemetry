import 'package:acc_dashboard/src/core/palette.dart';
import 'package:acc_dashboard/src/feature/telemetry/controller/dashboard_controller.dart';
import 'package:acc_dashboard/src/feature/telemetry/domain/telemetry.dart';
import 'package:acc_dashboard/src/feature/telemetry/widget/dashboard_screen.dart';
import 'package:acc_dashboard/src/feature/telemetry/widget/gauges/rpm_bar.dart';
import 'package:acc_dashboard/src/feature/telemetry/widget/gauges/tyres.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'fakes.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    // wakelock_plus talks to the platform; answer its calls.
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger.setMockMessageHandler(
      'dev.flutter.pigeon.wakelock_plus_platform_interface.WakelockPlusApi.toggle',
      (message) async => const StandardMessageCodec().encodeMessage(<Object?>[]),
    );
  });

  testWidgets('renders live data and repaints only changed gauges', (tester) async {
    await tester.binding.setSurfaceSize(const Size(900, 420));
    final s = makeService();
    final controller = DashboardController(service: s.service);
    await tester.pumpWidget(
      MaterialApp(
        theme: darkTheme(),
        home: DashboardScreen(controller: controller),
      ),
    );

    s.telemetry
      ..setLink(const LinkState.connected())
      ..emit(const TelemetryEvent.bridge(BridgeInfo(state: BridgeState.live, mock: true)))
      ..emit(const TelemetryEvent.session(SessionInfo(maxRpm: 9000, maxFuel: 120)))
      ..emit(
        const TelemetryEvent.graphics(
          GraphicsSample(
            position: 3,
            completedLaps: 4,
            fuelPerLap: 3,
            bestLap: Duration(milliseconds: 107986),
            lastLap: Duration(milliseconds: 108741),
            currentLap: Duration(milliseconds: 63412),
            tcLevel: 3,
            absLevel: 2,
            flag: RaceFlag.yellow,
          ),
        ),
      )
      ..emit(
        const TelemetryEvent.physics(
          PhysicsSample(
            rpm: 7000,
            gear: Gear.forward(4),
            speedKmh: 187,
            fuel: 30,
            tyrePressure: Wheels(frontLeft: 26.5, frontRight: 27.8, rearLeft: 25, rearRight: 26.9),
          ),
        ),
      );
    await tester.pump();

    expect(find.text('LIVE · MOCK'), findsOneWidget);
    expect(find.text('P3   LAP 5'), findsOneWidget);
    expect(find.text('TC 3'), findsOneWidget);
    expect(find.text('ABS 2'), findsOneWidget);
    expect(find.text('1:47.986'), findsOneWidget);
    expect(find.text('1:48.741'), findsOneWidget);
    expect(find.text('1:03.4'), findsOneWidget);

    // A physics update that changes only rpm must not rebuild the tyre gauge.
    final tyres = tester.widget<CustomPaint>(
      find.byWidgetPredicate((w) => w is CustomPaint && w.painter is TyresPainter),
    );
    s.telemetry.emit(
      const TelemetryEvent.physics(
        PhysicsSample(
          rpm: 8900,
          gear: Gear.forward(4),
          speedKmh: 187,
          fuel: 30,
          tyrePressure: Wheels(frontLeft: 26.5, frontRight: 27.8, rearLeft: 25, rearRight: 26.9),
        ),
      ),
    );
    await tester.pump();
    final tyresAfter = tester.widget<CustomPaint>(
      find.byWidgetPredicate((w) => w is CustomPaint && w.painter is TyresPainter),
    );
    expect(identical(tyres, tyresAfter), isTrue);
    final rpm = tester.widget<RpmBar>(find.byType(RpmBar));
    expect(rpm.rpm, 8900);
    expect(controller.state.shiftLight.name, 'shift');

    // The blink animation runs while in the shift zone.
    await tester.pump(const Duration(milliseconds: 200));
    expect(tester.hasRunningAnimations, isTrue);

    await tester.pumpWidget(const SizedBox());
    expect(s.telemetry.disconnects, 1);
    controller.dispose();
  });

  test('tyre pressure colours follow the 26–27 psi window', () {
    expect(Palette.tyrePressure(26.5), Palette.green);
    expect(Palette.tyrePressure(26.0), Palette.green);
    expect(Palette.tyrePressure(27.0), Palette.green);
    expect(Palette.tyrePressure(25.2), Palette.blue);
    expect(Palette.tyrePressure(25.8), Palette.cyan);
    expect(Palette.tyrePressure(27.4), Palette.amber);
    expect(Palette.tyrePressure(28.0), Palette.red);
  });
}
