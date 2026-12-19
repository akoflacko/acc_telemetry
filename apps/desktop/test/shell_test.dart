import 'package:acc_desktop/src/app/app.dart';
import 'package:acc_desktop/src/app/dependencies.dart';
import 'package:acc_desktop/src/rust/api/engine.dart' as rust;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'fakes.dart';

void main() {
  testWidgets('home shows ACC and phone status, live values; settings apply', (tester) async {
    await tester.binding.setSurfaceSize(const Size(1280, 800));
    final f = makeService();
    await tester.pumpWidget(
      DependenciesScope(
        dependencies: Dependencies(engineService: f.service),
        child: const App(),
      ),
    );
    await tester.pumpAndSettle();
    expect(f.engine.starts.single, (wsPort: 9100, mock: false), reason: 'auto start with saved settings');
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
    expect(find.text('monza · amr_v8_vantage_gt3'), findsOneWidget);
    expect(find.text('188 км/ч'), findsOneWidget);
    expect(find.text('7000 / 7300'), findsOneWidget);

    f.engine.statusController.add(
      statusDto(state: rust.BridgeStateDto.waitingForGame, port: 9100, message: 'ACC not running'),
    );
    await tester.pump();
    expect(find.text('Ждём ACC'), findsOneWidget);
    expect(find.text('ACC not running'), findsOneWidget);
    expect(find.text('monza · amr_v8_vantage_gt3'), findsNothing);

    await tester.tap(find.text('Настройки'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byKey(const ValueKey('port')), '9200');
    await tester.tap(find.byKey(const ValueKey('mock')));
    await tester.tap(find.byKey(const ValueKey('apply')));
    await tester.pumpAndSettle();
    expect(find.text('Сохранено, движок перезапущен'), findsOneWidget);
    expect(f.settings.value, const rust.EngineSettings(wsPort: 9200, mock: true));
    expect(f.engine.starts.last, (wsPort: 9200, mock: true));

    await tester.tap(find.text('Главная'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('stop')));
    await tester.pumpAndSettle();
    expect(f.engine.stops, 1);
    expect(find.byKey(const ValueKey('start')), findsOneWidget);
  });
}
