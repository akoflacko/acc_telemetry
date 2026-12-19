import 'dart:typed_data';

import 'package:acc_desktop/src/core/lap_label.dart';
import 'package:acc_desktop/src/core/palette.dart';
import 'package:acc_desktop/src/core/selected.dart';
import 'package:acc_desktop/src/feature/history/controller/history_controller.dart';
import 'package:acc_shared/acc_shared.dart';
import 'package:flutter/material.dart';

/// Sessions and laps with filters; progress of the best lap per day and of a
/// chosen corner.
class HistoryScreen extends StatelessWidget {
  const HistoryScreen({required this.controller, super.key});

  final HistoryController controller;

  @override
  Widget build(BuildContext context) => Selected<HistoryState, HistoryState>(
    controller: controller,
    selector: (s) => s,
    builder: (context, s) => ListView(
      padding: const EdgeInsets.all(24),
      children: [
        Wrap(
          spacing: 16,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            const Text('История', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w700)),
            DropdownButton<TrackCar?>(
              key: const ValueKey('history-filter'),
              value: s.pairs.contains(s.filter) ? s.filter : null,
              items: [
                const DropdownMenuItem<TrackCar?>(child: Text('Все трассы и машины')),
                for (final p in s.pairs)
                  DropdownMenuItem<TrackCar?>(value: p, child: Text('${p.track} · ${p.carModel}')),
              ],
              onChanged: controller.setFilter,
            ),
            FilterChip(
              key: const ValueKey('clean-only'),
              label: const Text('Только чистые круги'),
              selected: s.cleanOnly,
              onSelected: controller.setCleanOnly,
            ),
            IconButton(onPressed: controller.load, icon: const Icon(Icons.refresh), tooltip: 'Обновить'),
            if (s.loading) const SizedBox.square(dimension: 16, child: CircularProgressIndicator(strokeWidth: 2)),
          ],
        ),
        if (s.error != null) Text(s.error!, style: const TextStyle(color: Palette.red)),
        if (s.progress case final p? when p.days.isNotEmpty) ...[
          const SizedBox(height: 16),
          _ProgressCard(progress: p, segment: s.segment, onSegment: controller.setSegment),
        ],
        const SizedBox(height: 16),
        for (final session in s.visibleSessions)
          Card(
            margin: const EdgeInsets.only(bottom: 8),
            child: ExpansionTile(
              key: PageStorageKey('session-${session.id}'),
              title: Text('${formatDateTime(session.startedAt)} · ${session.track} · ${session.carModel}'),
              subtitle: Text(
                '${session.sessionType}${session.source == 'mock' ? ' · демо' : ''} · кругов: ${s.lapsOf(session.id).length}',
                style: const TextStyle(color: Palette.textDim),
              ),
              children: [
                for (final lap in s.lapsOf(session.id))
                  ListTile(
                    dense: true,
                    title: Text(
                      lapLabel(lap),
                      style: TextStyle(
                        color: lap.isBest ? Palette.green : (lap.flags.isClean ? Palette.text : Palette.textDim),
                        fontFeatures: const [FontFeature.tabularFigures()],
                      ),
                    ),
                    subtitle: lap.note == null && lap.setupName == null
                        ? null
                        : Text([lap.setupName, lap.note].whereType<String>().join(' · ')),
                    trailing: Text(
                      lap.sectors.map((d) => formatLapTime(d).replaceFirst('0:', '')).join('  '),
                      style: const TextStyle(color: Palette.textDim, fontFeatures: [FontFeature.tabularFigures()]),
                    ),
                  ),
              ],
            ),
          ),
        if (!s.loading && s.visibleSessions.isEmpty)
          const Text('Сессий пока нет.', style: TextStyle(color: Palette.textDim)),
      ],
    ),
  );
}

class _ProgressCard extends StatelessWidget {
  const _ProgressCard({required this.progress, required this.segment, required this.onSegment});

  final Progress progress;
  final int? segment;
  final ValueChanged<int?> onSegment;

  @override
  Widget build(BuildContext context) {
    final days = progress.days;
    final best = Float32List.fromList([for (final d in days) d.bestLap.inMilliseconds / 1000]);
    final seg = segment;
    final segValues = seg == null
        ? null
        : Float32List.fromList([for (final d in days) seg < d.bestSegmentMs.length ? d.bestSegmentMs[seg] / 1000 : 0]);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Прогресс по дням: ${days.first.day.toString().substring(0, 10)} … ${days.last.day.toString().substring(0, 10)} '
              '(${days.length} дн.)',
              style: const TextStyle(color: Palette.textDim),
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: 160,
              child: LineChart(
                title: 'Лучший круг за день',
                unit: 'с',
                decimals: 2,
                xLabels: [for (final d in days) d.day.toString().substring(5, 10)],
                series: [ChartSeries(values: best, color: Palette.green, width: 2)],
              ),
            ),
            const SizedBox(height: 8),
            DropdownButton<int?>(
              key: const ValueKey('progress-segment'),
              value: seg,
              hint: const Text('Прогресс по повороту'),
              items: [
                for (final (i, name) in progress.segmentNames.indexed)
                  DropdownMenuItem<int?>(value: i, child: Text(name)),
              ],
              onChanged: onSegment,
            ),
            if (segValues != null)
              SizedBox(
                height: 140,
                child: LineChart(
                  title: progress.segmentNames[seg!],
                  unit: 'с',
                  decimals: 3,
                  xLabels: [for (final d in days) d.day.toString().substring(5, 10)],
                  series: [ChartSeries(values: segValues, color: Palette.amber, width: 2)],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
