import 'package:acc_desktop/src/core/format.dart';
import 'package:acc_desktop/src/core/lap_label.dart';
import 'package:acc_desktop/src/core/palette.dart';
import 'package:acc_desktop/src/core/qr_code.dart';
import 'package:acc_desktop/src/core/selected.dart';
import 'package:acc_desktop/src/feature/engine/controller/engine_controller.dart';
import 'package:acc_desktop/src/feature/engine/domain/engine.dart';
import 'package:acc_desktop/src/feature/engine/widget/status_view.dart';
import 'package:acc_desktop/src/feature/laps/controller/home_controller.dart';
import 'package:acc_desktop/src/feature/laps/widget/car_view.dart';
import 'package:acc_shared/acc_shared.dart';
import 'package:flutter/material.dart';

/// Home: connection to ACC and the phone (with a QR code to connect), the best
/// lap of the selected track + car with its map and sectors, the theoretical
/// best, the last session, and live values while driving.
class HomeScreen extends StatelessWidget {
  const HomeScreen({required this.controller, required this.home, super.key});

  final EngineController controller;
  final HomeController home;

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
          SizedBox(width: 520, child: _sel((s) => s.status, (_, s) => _PhoneCard(status: s))),
        ],
      ),
      const SizedBox(height: 16),
      _sel((s) => s.live, (_, live) => live == null ? const SizedBox.shrink() : _LiveCard(live: live, home: home)),
      const SizedBox(height: 16),
      Selected<HomeState, HomeState>(
        controller: home,
        selector: (s) => s,
        builder: (_, s) => _Overview(state: s, home: home),
      ),
    ],
  );
}

class _Card extends StatelessWidget {
  const _Card({required this.title, required this.children, this.trailing});

  final String title;
  final List<Widget> children;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) => Card(
    child: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(title, style: const TextStyle(color: Palette.textDim, fontSize: 13)),
              ),
              ?trailing,
            ],
          ),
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
    final ip = status.localIps.firstOrNull;
    return _Card(
      title: 'Телефон (WebSocket)',
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  StatusPill(color: color, label: label),
                  const SizedBox(height: 10),
                  if (status.isRunning) ...[
                    for (final ip in status.localIps)
                      SelectableText(
                        '$ip:${status.wsPort}',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          fontFeatures: [FontFeature.tabularFigures()],
                        ),
                      ),
                    const SizedBox(height: 8),
                    const Text(
                      'Отсканируйте QR-код в приложении на телефоне,\nчтобы подключиться автоматически.',
                      style: TextStyle(color: Palette.textDim, fontSize: 12),
                    ),
                  ] else
                    const Text(
                      'Запустите движок, чтобы телефон мог подключиться',
                      style: TextStyle(color: Palette.textDim),
                    ),
                ],
              ),
            ),
            if (status.isRunning && ip != null) ...[
              const SizedBox(width: 12),
              QrCodeView(key: const ValueKey('qr'), data: 'ws://$ip:${status.wsPort}/', size: 150),
            ],
          ],
        ),
      ],
    );
  }
}

class _LiveCard extends StatelessWidget {
  const _LiveCard({required this.live, required this.home});

  final LiveTelemetry live;
  final HomeController home;

  @override
  Widget build(BuildContext context) => _Card(
    title: live.track.isEmpty ? 'Телеметрия' : 'В эфире: ${live.track} · ${live.carModel}',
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
      if ((live.x, live.z) case (final x?, final z?)) ...[
        const SizedBox(height: 12),
        SizedBox(
          height: 420,
          child: Selected<HomeState, LiveTrack?>(
            controller: home,
            selector: (s) => s.liveTrack,
            builder: (_, track) => LiveCarView(
              x: x,
              z: z,
              heading: live.heading,
              shape: live.shape,
              speed: live.speedKmh,
              lapClock: live.lapClock,
              track: track,
            ),
          ),
        ),
      ],
    ],
  );
}

class _Value extends StatelessWidget {
  const _Value(this.label, this.value, {this.color});

  final String label;
  final String value;
  final Color? color;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(label, style: const TextStyle(color: Palette.textDim, fontSize: 12)),
      Text(
        value,
        style: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: color,
          fontFeatures: const [FontFeature.tabularFigures()],
        ),
      ),
    ],
  );
}

class _Overview extends StatelessWidget {
  const _Overview({required this.state, required this.home});

  final HomeState state;
  final HomeController home;

  @override
  Widget build(BuildContext context) {
    final o = state.overview;
    final pairPicker = DropdownButton<TrackCar?>(
      key: const ValueKey('pair'),
      value: state.pairs.contains(state.pair) ? state.pair : null,
      hint: const Text('Трасса и машина'),
      underline: const SizedBox.shrink(),
      items: [for (final p in state.pairs) DropdownMenuItem(value: p, child: Text('${p.track} · ${p.carModel}'))],
      onChanged: home.selectPair,
    );
    if (state.error != null) {
      return _Card(
        title: 'Лучший круг',
        children: [Text(state.error!, style: const TextStyle(color: Palette.red))],
      );
    }
    if (o == null) {
      return _Card(
        title: 'Лучший круг',
        trailing: state.loading
            ? const SizedBox.square(dimension: 16, child: CircularProgressIndicator(strokeWidth: 2))
            : null,
        children: const [
          Text(
            'Пока нет записанных кругов. Запустите движок и проедьте несколько кругов — они сохранятся автоматически.',
            style: TextStyle(color: Palette.textDim),
          ),
        ],
      );
    }
    final best = o.bestLap;
    final theory = o.bySegments ?? o.bySectors;
    final gap = o.gapToTheoretical;
    return _Card(
      title: 'Лучший круг · ${o.trackName}',
      trailing: pairPicker,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 360,
              height: 260,
              child: o.mapX.isEmpty
                  ? const Center(
                      child: Text('Нет карты', style: TextStyle(color: Palette.textDim)),
                    )
                  : TrackMap(x: o.mapX, z: o.mapZ),
            ),
            const SizedBox(width: 24),
            Expanded(
              child: Wrap(
                spacing: 32,
                runSpacing: 16,
                children: [
                  _Value('Лучший круг', formatLapTime(best?.lapTime), color: Palette.green),
                  for (final (i, s) in (best?.sectors ?? const <Duration>[]).indexed)
                    _Value('S${i + 1}', formatLapTime(s).replaceFirst('0:', '')),
                  _Value('Теоретический лучший', formatLapTime(theory?.total)),
                  _Value(
                    'Отставание от теоретического',
                    gap == null ? '—' : formatDeltaTime(gap),
                    color: Palette.amber,
                  ),
                  if (o.bySectors case final t?) _Value('Теор. по секторам', formatLapTime(t.total)),
                  if (best != null)
                    _Value(
                      'Условия',
                      '${best.conditions.airTemp.round()}° / ${best.conditions.roadTemp.round()}° · ${best.conditions.grip}',
                    ),
                ],
              ),
            ),
          ],
        ),
        if (o.lastSession case final s?) ...[
          const SizedBox(height: 16),
          Text(
            'Последняя сессия: ${formatDateTime(s.startedAt)} · ${s.sessionType} · кругов: ${o.lastSessionLaps.length}',
            style: const TextStyle(color: Palette.textDim),
          ),
          const SizedBox(height: 6),
          for (final lap in o.lastSessionLaps.take(12))
            Text(
              lapLabel(lap),
              style: TextStyle(
                color: lap.isBest ? Palette.green : (lap.flags.isClean ? Palette.text : Palette.textDim),
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
        ],
      ],
    );
  }
}
