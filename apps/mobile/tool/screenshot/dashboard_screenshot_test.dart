// Renders the dashboard with sample data into ../../docs/dashboard.png:
//   flutter test tool/screenshot/dashboard_screenshot_test.dart
// SHIFT=1 renders the shift-light state; OUT=path overrides the file.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:acc_dashboard/src/core/palette.dart';
import 'package:acc_dashboard/src/feature/telemetry/controller/dashboard_controller.dart';
import 'package:acc_dashboard/src/feature/telemetry/domain/telemetry.dart';
import 'package:acc_dashboard/src/feature/telemetry/widget/dashboard_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../test/fakes.dart';

Future<void> loadFonts() async {
  const dir = '/opt/flutter/bin/cache/artifacts/material_fonts';
  final loader = FontLoader('Roboto');
  for (final f in ['Roboto-Regular', 'Roboto-Bold', 'Roboto-Black', 'Roboto-Medium']) {
    loader.addFont(Future.value(ByteData.sublistView(File('$dir/$f.ttf').readAsBytesSync())));
  }
  await loader.load();
  final icons = FontLoader('MaterialIcons')
    ..addFont(Future.value(ByteData.sublistView(File('$dir/MaterialIcons-Regular.otf').readAsBytesSync())));
  await icons.load();
}

void main() {
  testWidgets('screenshot', (tester) async {
    await tester.runAsync(loadFonts);
    await tester.binding.setSurfaceSize(const Size(844, 390));
    tester.view.devicePixelRatio = 2;
    final s = makeService();
    final c = DashboardController(service: s.service);
    final key = GlobalKey();
    await tester.pumpWidget(
      RepaintBoundary(
        key: key,
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: darkTheme().copyWith(textTheme: darkTheme().textTheme.apply(fontFamily: 'Roboto')),
          home: DefaultTextStyle(
            style: const TextStyle(fontFamily: 'Roboto'),
            child: DashboardScreen(controller: c),
          ),
        ),
      ),
    );
    final shift = Platform.environment['SHIFT'] == '1';
    s.telemetry
      ..setLink(const LinkState.connected())
      ..emit(const TelemetryEvent.bridge(BridgeInfo(state: BridgeState.live, mock: true)))
      ..emit(const TelemetryEvent.session(SessionInfo(maxRpm: 9250, maxFuel: 120)))
      ..emit(
        const TelemetryEvent.graphics(
          GraphicsSample(
            position: 3,
            completedLaps: 12,
            fuelPerLap: 2.9,
            bestLap: Duration(milliseconds: 107986),
            lastLap: Duration(milliseconds: 108741),
            currentLap: Duration(milliseconds: 63412),
            delta: Duration(milliseconds: -431),
            tcLevel: 3,
            absLevel: 2,
            flag: RaceFlag.yellow,
          ),
        ),
      )
      ..emit(
        TelemetryEvent.physics(
          PhysicsSample(
            rpm: shift ? 9100 : 7650,
            gear: const Gear.forward(4),
            speedKmh: 187.4,
            fuel: 30.4,
            tcActive: true,
            tyrePressure: const Wheels(frontLeft: 26.5, frontRight: 27.8, rearLeft: 25.1, rearRight: 26.9),
            tyreCoreTemp: const Wheels(frontLeft: 86, frontRight: 98, rearLeft: 72, rearRight: 84),
            brakeTemp: const Wheels(frontLeft: 455, frontRight: 470, rearLeft: 320, rearRight: 318),
          ),
        ),
      );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 130));
    final boundary = key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    await tester.runAsync(() async {
      final image = await boundary.toImage(pixelRatio: 2);
      final png = await image.toByteData(format: ui.ImageByteFormat.png);
      File(Platform.environment['OUT'] ?? '../../docs/dashboard.png').writeAsBytesSync(png!.buffer.asUint8List());
    });
    await tester.pumpWidget(const SizedBox());
  });
}
