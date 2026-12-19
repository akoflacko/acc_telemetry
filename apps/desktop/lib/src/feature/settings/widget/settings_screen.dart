import 'package:acc_desktop/src/core/lap_label.dart';
import 'package:acc_desktop/src/core/palette.dart';
import 'package:acc_desktop/src/feature/engine/domain/engine.dart';
import 'package:acc_desktop/src/feature/settings/controller/settings_controller.dart';
import 'package:acc_desktop/src/feature/settings/domain/game_folder.dart';
import 'package:acc_shared/acc_shared.dart';
import 'package:control/control.dart';
import 'package:file_selector/file_selector.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Settings: engine (phone port, demo mode, recording rate), analysis (track,
/// car, reference, pressure window) and AI (provider, model, key).
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({required this.controller, super.key});

  final SettingsController controller;

  @override
  Widget build(BuildContext context) => StateConsumer<SettingsController, SettingsState>(
    controller: controller,
    builder: (context, state, _) => switch (state) {
      SettingsLoading() => const Center(child: CircularProgressIndicator()),
      final SettingsReady s => ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const Text('Настройки', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w700)),
          if (s.error != null)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(
                s.error!,
                key: const ValueKey('settings-error'),
                style: const TextStyle(color: Palette.red),
              ),
            ),
          if (s.saved != null)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(
                s.saved!,
                key: const ValueKey('settings-saved'),
                style: const TextStyle(color: Palette.green),
              ),
            ),
          const SizedBox(height: 16),
          _EngineSection(
            key: ValueKey(s.engine),
            settings: s.engine,
            saving: s.saving,
            onApply: controller.applyEngine,
          ),
          const SizedBox(height: 16),
          _AnalysisSection(
            key: ValueKey(s.analysis),
            settings: s.analysis,
            pairs: s.pairs,
            references: s.referenceLaps,
            onApply: controller.applyAnalysis,
          ),
          const SizedBox(height: 16),
          _GameSection(folder: s.game, onChanged: controller.setGameFolder),
          const SizedBox(height: 16),
          _AiSection(
            key: ValueKey(s.ai),
            settings: s.ai,
            onApply: controller.applyAi,
            onProvider: controller.switchProvider,
            onKey: controller.setApiKey,
            onClearKey: controller.clearApiKey,
          ),
        ],
      ),
    },
  );
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Align(
    alignment: Alignment.centerLeft,
    child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 720),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
              const SizedBox(height: 12),
              ...children,
            ],
          ),
        ),
      ),
    ),
  );
}

class _EngineSection extends StatefulWidget {
  const _EngineSection({required this.settings, required this.saving, required this.onApply, super.key});

  final EngineSettings settings;
  final bool saving;
  final ValueChanged<EngineSettings> onApply;

  @override
  State<_EngineSection> createState() => _EngineSectionState();
}

class _EngineSectionState extends State<_EngineSection> {
  late final _port = TextEditingController(text: '${widget.settings.wsPort}');
  late final _rate = TextEditingController(text: '${widget.settings.recordRateHz}');
  late bool _mock = widget.settings.mock;

  @override
  void dispose() {
    _port.dispose();
    _rate.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => _Section(
    title: 'Движок',
    children: [
      TextField(
        key: const ValueKey('port'),
        controller: _port,
        keyboardType: TextInputType.number,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        decoration: const InputDecoration(labelText: 'Порт WebSocket для телефона', helperText: 'По умолчанию 9100'),
      ),
      const SizedBox(height: 12),
      TextField(
        key: const ValueKey('rate'),
        controller: _rate,
        keyboardType: TextInputType.number,
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        decoration: const InputDecoration(labelText: 'Частота записи, Гц', helperText: '10–500, по умолчанию 100'),
      ),
      SwitchListTile(
        key: const ValueKey('mock'),
        value: _mock,
        onChanged: (v) => setState(() => _mock = v),
        title: const Text('Демо-режим'),
        subtitle: const Text('Правдоподобная телеметрия без запущенной ACC'),
        contentPadding: EdgeInsets.zero,
      ),
      Align(
        alignment: Alignment.centerLeft,
        child: FilledButton(
          key: const ValueKey('apply'),
          onPressed: widget.saving
              ? null
              : () => widget.onApply(
                  EngineSettings(
                    wsPort: int.tryParse(_port.text) ?? 0,
                    mock: _mock,
                    recordRateHz: int.tryParse(_rate.text) ?? 0,
                  ),
                ),
          child: const Text('Сохранить и перезапустить'),
        ),
      ),
    ],
  );
}

class _AnalysisSection extends StatefulWidget {
  const _AnalysisSection({
    required this.settings,
    required this.pairs,
    required this.references,
    required this.onApply,
    super.key,
  });

  final AnalysisSettings settings;
  final List<TrackCar> pairs;
  final List<Lap> references;
  final ValueChanged<AnalysisSettings> onApply;

  @override
  State<_AnalysisSection> createState() => _AnalysisSectionState();
}

class _AnalysisSectionState extends State<_AnalysisSection> {
  late TrackCar? _pair = widget.settings.track == null || widget.settings.carModel == null
      ? null
      : TrackCar(track: widget.settings.track!, carModel: widget.settings.carModel!);
  late int? _reference = switch (widget.settings.reference) {
    ReferenceLap(:final lapId) => lapId,
    ReferenceBest() => null,
  };
  late final _low = TextEditingController(text: widget.settings.pressureLow.toStringAsFixed(1));
  late final _high = TextEditingController(text: widget.settings.pressureHigh.toStringAsFixed(1));
  late final _grid = TextEditingController(text: '${widget.settings.gridPoints}');

  @override
  void dispose() {
    _low.dispose();
    _high.dispose();
    _grid.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => _Section(
    title: 'Анализ',
    children: [
      DropdownButtonFormField<TrackCar?>(
        key: const ValueKey('analysis-pair'),
        initialValue: widget.pairs.contains(_pair) ? _pair : null,
        decoration: const InputDecoration(labelText: 'Трасса и машина'),
        items: [
          const DropdownMenuItem<TrackCar?>(child: Text('Из последней сессии')),
          for (final p in widget.pairs)
            DropdownMenuItem<TrackCar?>(value: p, child: Text('${p.track} · ${p.carModel}')),
        ],
        onChanged: (p) => setState(() => _pair = p),
      ),
      const SizedBox(height: 12),
      DropdownButtonFormField<int?>(
        key: const ValueKey('analysis-reference'),
        initialValue: widget.references.any((l) => l.id == _reference) ? _reference : null,
        decoration: const InputDecoration(labelText: 'Эталон'),
        items: [
          const DropdownMenuItem<int?>(child: Text('Свой лучший круг')),
          for (final l in widget.references) DropdownMenuItem<int?>(value: l.id, child: Text(lapLabel(l))),
        ],
        onChanged: (id) => setState(() => _reference = id),
      ),
      const SizedBox(height: 12),
      Row(
        children: [
          Expanded(
            child: TextField(
              key: const ValueKey('pressure-low'),
              controller: _low,
              decoration: const InputDecoration(labelText: 'Окно давления от, psi'),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              key: const ValueKey('pressure-high'),
              controller: _high,
              decoration: const InputDecoration(labelText: 'до, psi'),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              key: const ValueKey('grid'),
              controller: _grid,
              decoration: const InputDecoration(labelText: 'Точек сетки'),
            ),
          ),
        ],
      ),
      const SizedBox(height: 12),
      Align(
        alignment: Alignment.centerLeft,
        child: FilledButton(
          key: const ValueKey('apply-analysis'),
          onPressed: () => widget.onApply(
            widget.settings.copyWith(
              track: _pair?.track,
              carModel: _pair?.carModel,
              reference: _reference == null ? const ReferenceChoice.best() : ReferenceChoice.lap(_reference!),
              pressureLow: double.tryParse(_low.text.replaceAll(',', '.')) ?? 0,
              pressureHigh: double.tryParse(_high.text.replaceAll(',', '.')) ?? 0,
              gridPoints: int.tryParse(_grid.text) ?? 0,
            ),
          ),
          child: const Text('Сохранить'),
        ),
      ),
    ],
  );
}

class _GameSection extends StatelessWidget {
  const _GameSection({required this.folder, required this.onChanged});

  final GameFolder folder;
  final ValueChanged<String?> onChanged;

  Future<void> _choose() async {
    final path = await getDirectoryPath(initialDirectory: folder.path, confirmButtonText: 'Выбрать папку ACC');
    if (path != null) onChanged(path);
  }

  @override
  Widget build(BuildContext context) => _Section(
    title: 'Папка игры',
    children: [
      const Text(
        'Из неё приложение читает края трасс для крупного плана. Файлы игры не меняются и никуда не копируются.',
        style: TextStyle(color: Palette.textDim),
      ),
      const SizedBox(height: 12),
      Text(
        folder.path == null
            ? 'ACC не найдена: карта будет без краёв'
            : '${folder.path}\nтрасс с краями: ${folder.tracks}',
        key: const ValueKey('game-folder'),
        style: TextStyle(color: folder.tracks > 0 ? Palette.text : Palette.amber),
      ),
      const SizedBox(height: 12),
      Wrap(
        spacing: 12,
        children: [
          OutlinedButton.icon(onPressed: _choose, icon: const Icon(Icons.folder_open), label: const Text('Выбрать…')),
          if (folder.custom) TextButton(onPressed: () => onChanged(null), child: const Text('Искать через Steam')),
        ],
      ),
    ],
  );
}

class _AiSection extends StatefulWidget {
  const _AiSection({
    required this.settings,
    required this.onApply,
    required this.onProvider,
    required this.onKey,
    required this.onClearKey,
    super.key,
  });

  final AiSettings settings;
  final ValueChanged<AiSettings> onApply;
  final ValueChanged<AiProvider> onProvider;
  final ValueChanged<String> onKey;
  final VoidCallback onClearKey;

  @override
  State<_AiSection> createState() => _AiSectionState();
}

class _AiSectionState extends State<_AiSection> {
  late final _model = TextEditingController(text: widget.settings.model);
  late final _url = TextEditingController(text: widget.settings.baseUrl);
  final _key = TextEditingController();

  @override
  void dispose() {
    _model.dispose();
    _url.dispose();
    _key.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => _Section(
    title: 'ИИ',
    children: [
      const Text(
        'Запрос уходит только по кнопке «Анализ с ИИ» на экране трассы, после показа того, что будет отправлено.',
        style: TextStyle(color: Palette.textDim),
      ),
      const SizedBox(height: 12),
      SegmentedButton<AiProvider>(
        key: const ValueKey('ai-provider'),
        segments: const [
          ButtonSegment(value: AiProvider.gemini, label: Text('Gemini')),
          ButtonSegment(value: AiProvider.openAiCompatible, label: Text('OpenAI-совместимый')),
        ],
        selected: {widget.settings.provider},
        onSelectionChanged: (v) => widget.onProvider(v.first),
      ),
      const SizedBox(height: 12),
      TextField(
        key: const ValueKey('ai-model'),
        controller: _model,
        decoration: InputDecoration(
          labelText: 'Модель',
          helperText: widget.settings.provider == AiProvider.gemini
              ? 'например gemini-2.5-flash'
              : 'например openai/gpt-4o-mini (OpenRouter), llama-3.1-8b-instant (Groq), llama3.1 (Ollama)',
        ),
      ),
      const SizedBox(height: 12),
      TextField(
        key: const ValueKey('ai-url'),
        controller: _url,
        decoration: const InputDecoration(
          labelText: 'Адрес API (base_url)',
          helperText: 'Groq: https://api.groq.com/openai/v1 · Ollama: http://localhost:11434/v1',
        ),
      ),
      const SizedBox(height: 12),
      Align(
        alignment: Alignment.centerLeft,
        child: FilledButton(
          key: const ValueKey('apply-ai'),
          onPressed: () => widget.onApply(widget.settings.copyWith(model: _model.text, baseUrl: _url.text)),
          child: const Text('Сохранить'),
        ),
      ),
      const Divider(height: 32),
      Text(
        widget.settings.hasKey ? 'Ключ сохранён в системном хранилище' : 'Ключ не задан',
        style: TextStyle(color: widget.settings.hasKey ? Palette.green : Palette.amber),
      ),
      const SizedBox(height: 8),
      Row(
        children: [
          Expanded(
            child: TextField(
              key: const ValueKey('ai-key'),
              controller: _key,
              obscureText: true,
              decoration: const InputDecoration(labelText: 'API-ключ', isDense: true),
            ),
          ),
          const SizedBox(width: 8),
          FilledButton.tonal(
            key: const ValueKey('ai-key-save'),
            onPressed: () {
              widget.onKey(_key.text);
              _key.clear();
            },
            child: const Text('Сохранить ключ'),
          ),
          const SizedBox(width: 8),
          TextButton(onPressed: widget.settings.hasKey ? widget.onClearKey : null, child: const Text('Удалить')),
        ],
      ),
    ],
  );
}
