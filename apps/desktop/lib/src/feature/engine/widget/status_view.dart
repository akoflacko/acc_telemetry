import 'package:acc_desktop/src/core/palette.dart';
import 'package:acc_desktop/src/feature/engine/domain/engine.dart';
import 'package:acc_shared/acc_shared.dart';
import 'package:flutter/material.dart';

/// Colour and text of the ACC connection.
(Color, String) accLabel(EngineStatus s) => switch (s.state) {
  EngineState.stopped => (Palette.textDim, 'Остановлен'),
  EngineState.starting => (Palette.amber, 'Запуск…'),
  EngineState.waitingForGame => (Palette.amber, 'Ждём ACC'),
  EngineState.notLive => (Palette.cyan, 'ACC: ${_acc(s.accStatus)}'),
  EngineState.live => (Palette.green, s.mock ? 'В эфире (демо)' : 'В эфире'),
};

String _acc(AccStatus s) => switch (s) {
  AccStatus.off => 'выключена',
  AccStatus.replay => 'повтор',
  AccStatus.pause => 'пауза',
  AccStatus.live => 'на трассе',
  AccStatus.unknown => 'меню',
};

/// Colour and text of the phone server.
(Color, String) phoneLabel(EngineStatus s) => switch (s) {
  EngineStatus(isRunning: false) => (Palette.textDim, 'Сервер выключен'),
  EngineStatus(phoneClients: 0) => (Palette.amber, 'Телефон не подключён'),
  EngineStatus(phoneClients: 1) => (Palette.green, 'Подключён 1 телефон'),
  EngineStatus(:final phoneClients) => (Palette.green, 'Подключено телефонов: $phoneClients'),
};

/// A coloured dot with a label.
class StatusPill extends StatelessWidget {
  const StatusPill({required this.color, required this.label, super.key});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      Container(
        width: 10,
        height: 10,
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      ),
      const SizedBox(width: 8),
      Text(label, style: const TextStyle(color: Palette.text, fontSize: 14)),
    ],
  );
}
