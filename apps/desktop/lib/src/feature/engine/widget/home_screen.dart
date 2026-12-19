import 'package:acc_desktop/src/core/format.dart';
import 'package:acc_desktop/src/core/palette.dart';
import 'package:acc_desktop/src/core/selected.dart';
import 'package:acc_desktop/src/feature/engine/controller/engine_controller.dart';
import 'package:acc_desktop/src/feature/engine/domain/engine.dart';
import 'package:acc_desktop/src/feature/engine/widget/status_view.dart';
import 'package:flutter/material.dart';

/// Home: connection to ACC and to the phone, live values.
class HomeScreen extends StatelessWidget {
  const HomeScreen({required this.controller, super.key});

  final EngineController controller;

  Widget _sel<T>(T Function(EngineViewState s) selector, Widget Function(BuildContext, T) builder) =>
      Selected<EngineViewState, T>(controller: controller, selector: selector, builder: builder);

  @override
  Widget build(BuildContext context) => ListView(
    padding: const EdgeInsets.all(24),
    children: [
      const Text('Главная', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w700)),
      const SizedBox(height: 16),
      Wrap(
        spacing: 16,
        runSpacing: 16,
        children: [
          SizedBox(
            width: 360,
            child: _sel(
              (s) => (s.status, s.error),
              (_, v) => _AccCard(status: v.$1, error: v.$2, controller: controller),
            ),
          ),
          SizedBox(width: 360, child: _sel((s) => s.status, (_, s) => _PhoneCard(status: s))),
        ],
      ),
      const SizedBox(height: 16),
      _sel((s) => s.live, (_, live) => live == null ? const SizedBox.shrink() : _LiveCard(live: live)),
    ],
  );
}

class _Card extends StatelessWidget {
  const _Card({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Card(
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(color: Palette.textDim, fontSize: 13)),
          const SizedBox(height: 10),
          ...children,
        ],
      ),
    ),
  );
}

class _AccCard extends StatelessWidget {
  const _AccCard({required this.status, required this.error, required this.controller});

  final EngineStatus status;
  final String? error;
  final EngineController controller;

  @override
  Widget build(BuildContext context) {
    final (color, label) = accLabel(status);
    final problem = error ?? status.error;
    return _Card(
      title: 'ACC',
      children: [
        StatusPill(color: color, label: label),
        if (status.message.isNotEmpty && status.state != EngineState.live) ...[
          const SizedBox(height: 6),
          Text(status.message, style: const TextStyle(color: Palette.textDim, fontSize: 12)),
        ],
        if (problem != null) ...[
          const SizedBox(height: 6),
          Text(problem, style: const TextStyle(color: Palette.red, fontSize: 12)),
        ],
        const SizedBox(height: 12),
        if (status.isRunning)
          OutlinedButton.icon(
            key: const ValueKey('stop'),
            onPressed: controller.stop,
            icon: const Icon(Icons.stop),
            label: const Text('Остановить'),
          )
        else
          FilledButton.icon(
            key: const ValueKey('start'),
            onPressed: controller.start,
            icon: const Icon(Icons.play_arrow),
            label: const Text('Запустить'),
          ),
      ],
    );
  }
}

class _PhoneCard extends StatelessWidget {
  const _PhoneCard({required this.status});

  final EngineStatus status;

  @override
  Widget build(BuildContext context) {
    final (color, label) = phoneLabel(status);
    return _Card(
      title: 'Телефон (WebSocket)',
      children: [
        StatusPill(color: color, label: label),
        const SizedBox(height: 10),
        if (status.isRunning)
          for (final ip in status.localIps)
            SelectableText(
              '$ip:${status.wsPort}',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                fontFeatures: [FontFeature.tabularFigures()],
              ),
            )
        else
          const Text('Запустите движок, чтобы телефон мог подключиться', style: TextStyle(color: Palette.textDim)),
      ],
    );
  }
}

class _LiveCard extends StatelessWidget {
  const _LiveCard({required this.live});

  final LiveTelemetry live;

  @override
  Widget build(BuildContext context) => _Card(
    title: live.track.isEmpty ? 'Телеметрия' : '${live.track} · ${live.carModel}',
    children: [
      Wrap(
        spacing: 32,
        runSpacing: 12,
        children: [
          _Value('Передача', live.gear.label),
          _Value('Скорость', '${live.speedKmh.round()} км/ч'),
          _Value('Обороты', live.maxRpm > 0 ? '${live.rpm} / ${live.maxRpm}' : '${live.rpm}'),
          _Value('Топливо', '${live.fuel.toStringAsFixed(1)} л'),
          _Value('Круг', '${live.completedLaps + 1}'),
          _Value('Текущий', formatLap(live.currentLap)),
          _Value('Последний', formatLap(live.lastLap)),
          _Value('Лучший', formatLap(live.bestLap)),
          _Value('Дельта', live.bestLap == null ? '—' : formatDelta(live.delta)),
        ],
      ),
    ],
  );
}

class _Value extends StatelessWidget {
  const _Value(this.label, this.value);

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(label, style: const TextStyle(color: Palette.textDim, fontSize: 12)),
      Text(
        value,
        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w700, fontFeatures: [FontFeature.tabularFigures()]),
      ),
    ],
  );
}
