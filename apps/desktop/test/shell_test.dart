import 'package:acc_desktop/src/app/app.dart';
import 'package:acc_desktop/src/app/dependencies.dart';
import 'package:acc_desktop/src/core/qr_code.dart';
import 'package:acc_desktop/src/feature/laps/widget/car_view.dart';
import 'package:acc_desktop/src/rust/api/engine.dart' as rust;
import 'package:acc_desktop/src/rust/api/laps.dart' as rust;
import 'package:acc_shared/acc_shared.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'fakes.dart';

Future<void> open(WidgetTester tester, String destination) async {
  await tester.tap(find.text(destination).first);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('home: status, QR for the phone, best lap and overview', (tester) async {
    await tester.binding.setSurfaceSize(const Size(1400, 1000));
    final f = makeFakes();
    await tester.pumpWidget(DependenciesScope(dependencies: f.deps, child: const App()));
    await tester.pumpAndSettle();
    expect(f.engine.starts.single, (wsPort: 9100, mock: false, rate: 100), reason: 'auto start with saved settings');
    expect(find.text('Запуск…'), findsOneWidget);

    f.engine.statusController.add(
      statusDto(
        state: rust.BridgeStateDto.live,
        acc: rust.AccStatusDto.live,
        port: 9100,
        phones: 1,
        ips: ['192.168.1.20'],
      ),
    );
    f.engine.liveController.add(liveDto());
    await tester.pump();
    expect(find.text('В эфире'), findsOneWidget);
    expect(find.text('Подключён 1 телефон'), findsOneWidget);
    expect(find.text('192.168.1.20:9100'), findsOneWidget);
    final qr = tester.widget<QrCodeView>(find.byType(QrCodeView));
    expect(qr.data, 'ws://192.168.1.20:9100/', reason: 'the phone app connects to this URL');
    expect(find.text('1:47.900'), findsWidgets, reason: 'best lap');
    expect(find.text('+0.200'), findsOneWidget, reason: 'gap to the theoretical best');
    expect(find.byType(TrackMap), findsOneWidget);

    // The live car on the track, once the session is known.
    expect(find.byType(LiveCarView), findsOneWidget);
    f.laps.eventsController.add(
      const rust.LapEventDto.sessionStarted(sessionId: 7, track: 'monza', carModel: 'amr_v8_vantage_gt3'),
    );
    await tester.pumpAndSettle();
    expect(f.laps.liveTracks, contains('monza'));
    final map = tester.widget<CloseUpMap>(find.byType(CloseUpMap));
    expect(map.edges, isNotNull);
    expect(map.cars, hasLength(2), reason: 'the car and the best lap');

    f.engine.statusController.add(
      statusDto(
        state: rust.BridgeStateDto.waitingForGame,
        port: 9100,
        ips: ['192.168.1.20'],
        message: 'ACC not running',
      ),
    );
    await tester.pump();
    expect(find.text('Ждём ACC'), findsOneWidget);
    expect(find.byType(QrCodeView), findsOneWidget, reason: 'the server keeps running without the game');

    await tester.tap(find.byKey(const ValueKey('stop')));
    await tester.pumpAndSettle();
    expect(f.engine.stops, 1);
    expect(find.byType(QrCodeView), findsNothing);
  });

  testWidgets('track: lap vs reference, segment selection from the map, AI preview before sending', (tester) async {
    await tester.binding.setSurfaceSize(const Size(1600, 1100));
    final f = makeFakes();
    await tester.pumpWidget(DependenciesScope(dependencies: f.deps, child: const App(autoStart: false)));
    await tester.pumpAndSettle();
    await open(tester, 'Трасса');
    expect(find.text('Autodromo Nazionale Monza'), findsOneWidget);
    expect(find.byType(DeltaChart), findsOneWidget);
    expect(find.byType(LineChart), findsWidgets);
    expect(find.text('Variante del Rettifilo'), findsOneWidget);

    // Replay: the car moves along the lap, and stops where it was paused.
    CloseUpMap map() => tester.widget<CloseUpMap>(find.byType(CloseUpMap));
    expect(map().cars, hasLength(2), reason: 'the lap and the reference');
    final start = map().cars.first.pose;
    await tester.tap(find.byKey(const ValueKey('replay-play')));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    await tester.tap(find.byKey(const ValueKey('replay-play')));
    await tester.pumpAndSettle();
    final moved = map().cars.first.pose;
    expect((moved.x, moved.z), isNot((start.x, start.z)));

    // Tap the corner on the list: its details appear.
    await tester.tap(find.byKey(const ValueKey('segment-0')));
    await tester.pumpAndSettle();
    expect(find.text('Начало торможения'), findsOneWidget);

    // AI: the preview dialog shows the request; nothing is sent until "Отправить".
    await tester.scrollUntilVisible(
      find.byKey(const ValueKey('ai-analyse')),
      400,
      scrollable: find.descendant(of: find.byKey(const ValueKey('track-details')), matching: find.byType(Scrollable)),
    );
    await tester.tap(find.byKey(const ValueKey('ai-analyse')));
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('ai-preview-text')), findsOneWidget);
    expect(f.ai.calls, ['preview']);
    await tester.tap(find.byKey(const ValueKey('ai-send')));
    await tester.pumpAndSettle();
    expect(f.ai.calls, ['preview', 'analyze']);
    expect(find.byKey(const ValueKey('ai-summary')), findsOneWidget);
    expect(find.text('Обновить'), findsOneWidget);
  });

  testWidgets('history and settings', (tester) async {
    await tester.binding.setSurfaceSize(const Size(1400, 1100));
    final f = makeFakes();
    await tester.pumpWidget(DependenciesScope(dependencies: f.deps, child: const App(autoStart: false)));
    await tester.pumpAndSettle();
    await open(tester, 'История');
    expect(find.textContaining('Прогресс по дням'), findsOneWidget);
    expect(find.textContaining('monza · porsche_992_gt3_r'), findsWidgets);

    await open(tester, 'Настройки');
    await tester.enterText(find.byKey(const ValueKey('port')), '9200');
    await tester.enterText(find.byKey(const ValueKey('rate')), '50');
    await tester.tap(find.byKey(const ValueKey('mock')));
    await tester.tap(find.byKey(const ValueKey('apply')));
    await tester.pumpAndSettle();
    expect(find.text('Сохранено, движок перезапущен'), findsOneWidget);
    expect(f.settings.value, const rust.EngineSettings(wsPort: 9200, mock: true, recordRateHz: 50));

    expect(find.textContaining('трасс с краями: 25'), findsOneWidget);
    await tester.ensureVisible(find.byKey(const ValueKey('ai-key')));
    await tester.enterText(find.byKey(const ValueKey('ai-key')), 'AIza-test');
    await tester.tap(find.byKey(const ValueKey('ai-key-save')));
    await tester.pumpAndSettle();
    expect(f.settings.keys['gemini'], 'AIza-test');
    expect(find.text('Ключ сохранён в системном хранилище'), findsWidgets);
  });
}
