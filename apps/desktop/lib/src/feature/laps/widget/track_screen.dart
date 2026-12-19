import 'dart:typed_data';

import 'package:acc_desktop/src/core/lap_label.dart';
import 'package:acc_desktop/src/core/palette.dart';
import 'package:acc_desktop/src/core/selected.dart';
import 'package:acc_desktop/src/feature/ai/controller/ai_controller.dart';
import 'package:acc_desktop/src/feature/ai/widget/ai_panel.dart';
import 'package:acc_desktop/src/feature/laps/controller/track_controller.dart';
import 'package:acc_desktop/src/feature/laps/widget/car_view.dart';
import 'package:acc_shared/acc_shared.dart';
import 'package:file_selector/file_selector.dart';
import 'package:flutter/material.dart';

const _lapColor = lapColor;
const _refColor = referenceColor;
const _acclap = XTypeGroup(label: 'ACC lap', extensions: ['acclap']);

/// Colour of a segment by its delta: green gained, red lost, grey even.
Color deltaColor(Duration delta, Duration worst) {
  final ms = delta.inMilliseconds.toDouble();
  final scale = worst.inMilliseconds.abs().clamp(50, 100000).toDouble();
  final k = (ms.abs() / scale).clamp(0.15, 1.0);
  if (ms.abs() < 20) return const Color(0xFF8A94A3);
  return Color.lerp(const Color(0xFF3A4350), ms > 0 ? const Color(0xFFFF4D4D) : const Color(0xFF2BD96B), k)!;
}

/// The track screen. See [TrackController].
class TrackScreen extends StatefulWidget {
  const TrackScreen({required this.controller, required this.ai, super.key});

  final TrackController controller;
  final AiController ai;

  @override
  State<TrackScreen> createState() => _TrackScreenState();
}

class _TrackScreenState extends State<TrackScreen> {
  /// Mouse position over the charts, 0..1; local UI state so hovering repaints
  /// only the charts, not the screen.
  final _cursor = ValueNotifier<double?>(null);

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_syncAi);
    _syncAi();
  }

  void _syncAi() {
    final a = widget.controller.state.analysis;
    widget.ai.target(a?.lap.id, a?.reference.id);
  }

  @override
  void dispose() {
    widget.controller.removeListener(_syncAi);
    _cursor.dispose();
    super.dispose();
  }

  Future<void> _export() async {
    final lap = widget.controller.state.analysis?.lap;
    if (lap == null) return;
    final location = await getSaveLocation(
      suggestedName: '${lap.track}_${lap.carModel}_${formatLapTime(lap.lapTime).replaceAll(':', '-')}.acclap',
      acceptedTypeGroups: const [_acclap],
    );
    if (location != null) widget.controller.export(location.path);
  }

  Future<void> _import() async {
    final file = await openFile(acceptedTypeGroups: const [_acclap]);
    if (file != null) widget.controller.import(file.path);
  }

  @override
  Widget build(BuildContext context) => Selected<TrackState, TrackState>(
    controller: widget.controller,
    selector: (s) => s,
    builder: (context, s) {
      if (s.pair == null && !s.loading) {
        return const Center(
          child: Text('Нет записанных кругов. Проедьте несколько кругов.', style: TextStyle(color: Palette.textDim)),
        );
      }
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _Toolbar(state: s, controller: widget.controller, onExport: _export, onImport: _import),
          if (s.loading) const LinearProgressIndicator(minHeight: 2) else const SizedBox(height: 2),
          if (s.error != null || s.notice != null)
            MaterialBanner(
              content: Text(
                s.error ?? s.notice!,
                style: TextStyle(color: s.error != null ? Palette.red : Palette.text),
              ),
              actions: [TextButton(onPressed: widget.controller.clearNotice, child: const Text('OK'))],
            ),
          Expanded(
            child: switch (s.analysis) {
              null => const SizedBox.shrink(),
              final a => _Analysis(
                analysis: a,
                state: s,
                controller: widget.controller,
                ai: widget.ai,
                cursor: _cursor,
              ),
            },
          ),
        ],
      );
    },
  );
}

class _Toolbar extends StatelessWidget {
  const _Toolbar({required this.state, required this.controller, required this.onExport, required this.onImport});

  final TrackState state;
  final TrackController controller;
  final VoidCallback onExport;
  final VoidCallback onImport;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(24, 16, 24, 8),
    child: Wrap(
      spacing: 16,
      runSpacing: 8,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(
          state.analysis?.trackName ?? state.pair?.track ?? 'Трасса',
          style: const TextStyle(fontSize: 26, fontWeight: FontWeight.w700),
        ),
        DropdownButton<int>(
          key: const ValueKey('lap'),
          value: state.laps.any((l) => l.id == state.lapId) ? state.lapId : null,
          hint: const Text('Круг'),
          items: [for (final l in state.laps) DropdownMenuItem(value: l.id, child: Text(lapLabel(l)))],
          onChanged: (id) => id == null ? null : controller.selectLap(id),
        ),
        const Text('против', style: TextStyle(color: Palette.textDim)),
        DropdownButton<int?>(
          key: const ValueKey('reference'),
          value: state.references.any((l) => l.id == state.referenceId) ? state.referenceId : null,
          items: [
            const DropdownMenuItem<int?>(child: Text('Эталон из настроек (лучший)')),
            for (final l in state.references) DropdownMenuItem<int?>(value: l.id, child: Text(lapLabel(l))),
          ],
          onChanged: controller.selectReference,
        ),
        OutlinedButton.icon(
          onPressed: onExport,
          icon: const Icon(Icons.upload_file),
          label: const Text('Экспорт .acclap'),
        ),
        OutlinedButton.icon(onPressed: onImport, icon: const Icon(Icons.download), label: const Text('Импорт эталона')),
      ],
    ),
  );
}

class _Analysis extends StatelessWidget {
  const _Analysis({
    required this.analysis,
    required this.state,
    required this.controller,
    required this.ai,
    required this.cursor,
  });

  final LapAnalysis analysis;
  final TrackState state;
  final TrackController controller;
  final AiController ai;
  final ValueNotifier<double?> cursor;

  @override
  Widget build(BuildContext context) {
    final a = analysis;
    final selected = state.segment;
    final highlight = selected == null ? null : (selected.start, selected.end);
    final worst = a.segments.map((s) => s.delta).fold(Duration.zero, (m, d) => d.abs() > m ? d.abs() : m);
    final mapSegments = [
      for (final s in a.segments) MapSegment(start: s.start, end: s.end, color: deltaColor(s.delta, worst)),
    ];
    Widget chart(
      String title,
      String unit,
      Float32List lap,
      Float32List ref, {
      double? min,
      double? max,
      int decimals = 0,
    }) => SizedBox(
      height: 130,
      child: ValueListenableBuilder<double?>(
        valueListenable: cursor,
        builder: (_, c, _) => RepaintBoundary(
          child: LineChart(
            title: title,
            unit: unit,
            minY: min,
            maxY: max,
            decimals: decimals,
            highlight: highlight,
            cursor: c,
            onCursor: (v) => cursor.value = v,
            series: [
              ChartSeries(values: ref, color: _refColor, label: 'эталон'),
              ChartSeries(values: lap, color: _lapColor, label: 'круг'),
            ],
          ),
        ),
      ),
    );
    final replay = LapReplay(key: ValueKey(('replay', a.lap.id)), analysis: a, cursor: cursor, start: selected?.start);
    final corner = selected == null ? null : _SegmentDetails(segment: selected, length: a.trackLength);
    Widget details({Widget? first}) => ListView(
      key: const ValueKey('track-details'),
      padding: const EdgeInsets.fromLTRB(16, 8, 24, 24),
      children: [
        ?first,
        SizedBox(
          height: 150,
          child: ValueListenableBuilder<double?>(
            valueListenable: cursor,
            builder: (_, c, _) => RepaintBoundary(
              child: DeltaChart(deltaMs: a.delta, highlight: highlight, cursor: c, onCursor: (v) => cursor.value = v),
            ),
          ),
        ),
        chart('Скорость', 'км/ч', a.lapChannels.speed, a.referenceChannels.speed),
        chart('Газ', '%', a.lapChannels.gas, a.referenceChannels.gas, min: 0, max: 1, decimals: 2),
        chart('Тормоз', '%', a.lapChannels.brake, a.referenceChannels.brake, min: 0, max: 1, decimals: 2),
        chart('Руль', '', a.lapChannels.steer, a.referenceChannels.steer, min: -1, max: 1, decimals: 2),
        const SizedBox(height: 12),
        _Tyres(analysis: a),
        const SizedBox(height: 12),
        _Notes(key: ValueKey(a.lap.id), lap: a.lap, controller: controller),
        const SizedBox(height: 12),
        AiPanel(
          controller: ai,
          onSegment: (name) {
            final i = a.segments.indexWhere((s) => s.name == name);
            if (i >= 0) controller.selectSegment(i);
          },
        ),
      ],
    );
    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(
          width: 400,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                height: 300,
                child: ValueListenableBuilder<double?>(
                  valueListenable: cursor,
                  builder: (_, c, _) => TrackMap(
                    key: const ValueKey('map'),
                    x: a.mapX,
                    z: a.mapZ,
                    segments: mapSegments,
                    selected: state.selectedSegment,
                    cursor: c,
                    onSegmentTap: controller.selectSegment,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
                child: Text(
                  '${formatLapTime(a.lap.lapTime)} против ${formatLapTime(a.reference.lapTime)}: '
                  '${formatDeltaTime(a.totalDelta)}${a.cornersProvisional ? '\nГраницы поворотов предварительные' : ''}',
                  style: const TextStyle(color: Palette.textDim, fontSize: 12),
                ),
              ),
              Expanded(
                child: _SegmentList(analysis: a, selected: state.selectedSegment, onSelect: controller.selectSegment),
              ),
            ],
          ),
        ),
        const VerticalDivider(width: 1, color: Palette.panelBorder),
        Expanded(
          child: LayoutBuilder(
            builder: (context, box) {
              // The car and the charts stay in view together: side by side on a wide window.
              final padded = Padding(padding: const EdgeInsets.fromLTRB(16, 8, 24, 0), child: replay);
              return box.maxWidth >= 1300
                  ? Row(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Expanded(flex: 3, child: details()),
                        Expanded(
                          flex: 2,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Expanded(child: padded),
                              if (corner != null)
                                Padding(padding: const EdgeInsets.fromLTRB(16, 0, 24, 16), child: corner),
                            ],
                          ),
                        ),
                      ],
                    )
                  : Column(
                      children: [
                        SizedBox(height: (box.maxHeight * 0.38).clamp(200.0, 420.0), child: padded),
                        Expanded(child: details(first: corner)),
                      ],
                    );
            },
          ),
        ),
      ],
    );
  }
}

class _SegmentList extends StatelessWidget {
  const _SegmentList({required this.analysis, required this.selected, required this.onSelect});

  final LapAnalysis analysis;
  final int? selected;
  final ValueChanged<int?> onSelect;

  @override
  Widget build(BuildContext context) {
    final worst = analysis.segments.map((s) => s.delta).fold(Duration.zero, (m, d) => d.abs() > m ? d.abs() : m);
    return ListView.builder(
      itemCount: analysis.segments.length,
      itemBuilder: (_, i) {
        final s = analysis.segments[i];
        return ListTile(
          key: ValueKey('segment-$i'),
          dense: true,
          selected: i == selected,
          selectedTileColor: Palette.panel,
          leading: Icon(s.isCorner ? Icons.turn_right : Icons.straight, size: 18, color: deltaColor(s.delta, worst)),
          title: Text(s.name, style: TextStyle(color: s.isCorner ? Palette.text : Palette.textDim)),
          subtitle: s.isCorner
              ? Text(
                  'мин. ${s.lap.minSpeed.round()} / ${s.reference.minSpeed.round()} км/ч · '
                  'выход ${s.lap.exitSpeed.round()} / ${s.reference.exitSpeed.round()}',
                  style: const TextStyle(fontSize: 11, color: Palette.textDim),
                )
              : null,
          trailing: Text(
            formatDeltaTime(s.delta),
            style: TextStyle(
              color: s.delta.inMilliseconds > 20
                  ? Palette.red
                  : (s.delta.inMilliseconds < -20 ? Palette.green : Palette.textDim),
              fontFeatures: const [FontFeature.tabularFigures()],
              fontWeight: FontWeight.w600,
            ),
          ),
          onTap: () => onSelect(i),
        );
      },
    );
  }
}

class _SegmentDetails extends StatelessWidget {
  const _SegmentDetails({required this.segment, required this.length});

  final SegmentResult segment;
  final double length;

  String _m(double? pos) => pos == null ? '—' : '${(pos * length).round()} м';

  @override
  Widget build(BuildContext context) {
    final l = segment.lap;
    final r = segment.reference;
    TableRow row(String name, String a, String b) => TableRow(
      children: [
        Text(name, style: const TextStyle(color: Palette.textDim)),
        Text(a, style: const TextStyle(color: _lapColor)),
        Text(b, style: const TextStyle(color: _refColor)),
      ],
    );
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${segment.name}: ${formatDeltaTime(segment.delta)}',
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
            const SizedBox(height: 8),
            Table(
              columnWidths: const {0: FixedColumnWidth(220)},
              children: [
                row('', 'круг', 'эталон'),
                row(
                  'Время на участке',
                  formatLapTime(l.time).replaceFirst('0:', ''),
                  formatLapTime(r.time).replaceFirst('0:', ''),
                ),
                row('Начало торможения', _m(l.brakeStartPos), _m(r.brakeStartPos)),
                row('Пиковое давление тормоза', '${(l.brakePeak * 100).round()}%', '${(r.brakePeak * 100).round()}%'),
                row('Отпускание тормоза', _m(l.brakeReleasePos), _m(r.brakeReleasePos)),
                row(
                  'Минимальная скорость',
                  '${l.minSpeed.round()} км/ч @ ${_m(l.minSpeedPos)}',
                  '${r.minSpeed.round()} км/ч @ ${_m(r.minSpeedPos)}',
                ),
                row('Полный газ', _m(l.fullThrottlePos), _m(r.fullThrottlePos)),
                row('Скорость на входе', '${l.entrySpeed.round()} км/ч', '${r.entrySpeed.round()} км/ч'),
                row('Скорость на выходе', '${l.exitSpeed.round()} км/ч', '${r.exitSpeed.round()} км/ч'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Tyres extends StatelessWidget {
  const _Tyres({required this.analysis});

  final LapAnalysis analysis;

  @override
  Widget build(BuildContext context) {
    final a = analysis;
    final c = a.lap.conditions;
    Color color(TyreStats t) => t.low ? Palette.blue : (t.high ? Palette.red : Palette.green);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Шины (окно ${a.pressureLow.toStringAsFixed(1)}–${a.pressureHigh.toStringAsFixed(1)} psi) · '
              'воздух ${c.airTemp.toStringAsFixed(1)}°, трасса ${c.roadTemp.toStringAsFixed(1)}°, ${c.grip}, ${c.rain}'
              '${a.lap.setupName == null ? '' : ' · сетап: ${a.lap.setupName}'}',
              style: const TextStyle(color: Palette.textDim, fontSize: 13),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 24,
              runSpacing: 8,
              children: [
                for (final t in a.tyres)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(t.wheel, style: const TextStyle(color: Palette.textDim)),
                      Text(
                        '${t.pressureAvg.toStringAsFixed(2)} psi',
                        style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: color(t)),
                      ),
                      Text(
                        '${t.pressureMin.toStringAsFixed(1)}–${t.pressureMax.toStringAsFixed(1)} · в окне ${(t.inWindow * 100).round()}%',
                        style: const TextStyle(fontSize: 12, color: Palette.textDim),
                      ),
                      Text('${t.tempAvg.round()} °C (макс ${t.tempMax.round()})', style: const TextStyle(fontSize: 12)),
                    ],
                  ),
              ],
            ),
            const SizedBox(height: 8),
            SizedBox(
              height: 120,
              child: LineChart(
                title: 'Давление по кругу',
                unit: 'psi',
                decimals: 1,
                minY: a.pressureLow - 1.5,
                maxY: a.pressureHigh + 1.5,
                series: [
                  for (final (i, color) in [Palette.cyan, Palette.amber, Palette.blue, Palette.red].indexed)
                    ChartSeries(values: a.lapChannels.pressure[i], color: color, label: a.tyres[i].wheel, width: 1.2),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Notes extends StatefulWidget {
  const _Notes({required this.lap, required this.controller, super.key});

  final Lap lap;
  final TrackController controller;

  @override
  State<_Notes> createState() => _NotesState();
}

class _NotesState extends State<_Notes> {
  late final _setup = TextEditingController(text: widget.lap.setupName ?? '');
  late final _note = TextEditingController(text: widget.lap.note ?? '');

  @override
  void dispose() {
    _setup.dispose();
    _note.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Card(
    child: Padding(
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          SizedBox(
            width: 240,
            child: TextField(
              key: const ValueKey('setup'),
              controller: _setup,
              decoration: const InputDecoration(labelText: 'Сетап', isDense: true),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              key: const ValueKey('note'),
              controller: _note,
              decoration: const InputDecoration(labelText: 'Заметка к кругу', isDense: true),
            ),
          ),
          const SizedBox(width: 12),
          FilledButton.tonal(
            key: const ValueKey('save-notes'),
            onPressed: () => widget.controller.saveNotes(setupName: _setup.text, note: _note.text),
            child: const Text('Сохранить'),
          ),
        ],
      ),
    ),
  );
}
