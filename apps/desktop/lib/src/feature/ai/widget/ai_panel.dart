import 'package:acc_desktop/src/core/lap_label.dart';
import 'package:acc_desktop/src/core/palette.dart';
import 'package:acc_desktop/src/feature/ai/controller/ai_controller.dart';
import 'package:acc_shared/acc_shared.dart';
import 'package:control/control.dart';
import 'package:flutter/material.dart';

/// User-facing text of an AI failure.
String aiFailureText(AiFailed<Object?> f) => switch (f.kind) {
  AiFailureKind.noApiKey => 'Нет API-ключа. Добавьте его в Настройках → ИИ.',
  AiFailureKind.offline => 'Нет связи с провайдером ИИ. Проверьте интернет.',
  AiFailureKind.timeout => 'Провайдер не ответил вовремя. Попробуйте ещё раз.',
  AiFailureKind.rateLimited =>
    f.retryAfter == null
        ? 'Превышен лимит запросов провайдера. Подождите и попробуйте снова.'
        : 'Превышен лимит запросов. Повторите через ${f.retryAfter!.inSeconds} с.',
  AiFailureKind.unauthorized => 'Провайдер отклонил API-ключ. Проверьте ключ в настройках.',
  AiFailureKind.invalidResponse =>
    'Ответ модели не соответствует формату даже после повтора. Попробуйте ещё раз или другую модель.',
  AiFailureKind.provider => 'Ошибка провайдера: ${f.message}',
};

/// "Analyse with AI": only on click, after showing exactly what will be sent.
class AiPanel extends StatefulWidget {
  const AiPanel({required this.controller, this.onSegment, super.key});

  final AiController controller;

  /// A segment name was clicked in the answer.
  final ValueChanged<String>? onSegment;

  @override
  State<AiPanel> createState() => _AiPanelState();
}

class _AiPanelState extends State<AiPanel> {
  final _question = TextEditingController();
  bool _refreshRequested = false;

  @override
  void dispose() {
    _question.dispose();
    super.dispose();
  }

  Future<void> _onState(BuildContext context, AiController _, AiViewState previous, AiViewState current) async {
    final preview = current.preview;
    if (preview == null || identical(preview, previous.preview)) return;
    final refresh = _refreshRequested;
    _refreshRequested = false;
    if (preview.cached && !refresh) {
      // Nothing is sent: show the cached answer.
      widget.controller.run();
      return;
    }
    final send = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Отправить в ${preview.provider} (${preview.model})?'),
        content: SizedBox(
          width: 760,
          height: 520,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Уйдёт только эта сводка: трасса, машина, условия, время, метрики поворотов и шины. Сырые сэмплы не отправляются.',
                style: TextStyle(color: Palette.textDim),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: DecoratedBox(
                  decoration: BoxDecoration(border: Border.all(color: Palette.panelBorder)),
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(8),
                    child: SelectableText(
                      '${preview.system}\n\n${preview.user}',
                      key: const ValueKey('ai-preview-text'),
                      style: const TextStyle(fontFamily: 'monospace', fontSize: 12),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Отмена')),
          FilledButton(
            key: const ValueKey('ai-send'),
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Отправить'),
          ),
        ],
      ),
    );
    if (send ?? false) {
      widget.controller.run(refresh: refresh);
    } else {
      widget.controller.dismissPreview();
    }
  }

  void _analyse({bool refresh = false}) {
    _refreshRequested = refresh;
    widget.controller.preview();
  }

  @override
  Widget build(BuildContext context) => StateConsumer<AiController, AiViewState>(
    controller: widget.controller,
    listener: _onState,
    builder: (context, s, _) => Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Text('Разбор ИИ', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                const Spacer(),
                if (s.busy) const SizedBox.square(dimension: 18, child: CircularProgressIndicator(strokeWidth: 2)),
                const SizedBox(width: 12),
                if (s.answer == null)
                  FilledButton.icon(
                    key: const ValueKey('ai-analyse'),
                    onPressed: s.busy || s.lapId == null ? null : _analyse,
                    icon: const Icon(Icons.auto_awesome),
                    label: const Text('Анализ с ИИ'),
                  )
                else
                  OutlinedButton.icon(
                    key: const ValueKey('ai-refresh'),
                    onPressed: s.busy ? null : () => _analyse(refresh: true),
                    icon: const Icon(Icons.refresh),
                    label: const Text('Обновить'),
                  ),
              ],
            ),
            if (s.failure case final f?) ...[
              const SizedBox(height: 8),
              Text(
                aiFailureText(f),
                key: const ValueKey('ai-failure'),
                style: const TextStyle(color: Palette.red),
              ),
            ],
            if (s.answer case final a?) ...[
              const SizedBox(height: 8),
              Text(
                '${a.fromCache ? 'Сохранённый ответ' : 'Ответ'} ${a.provider} · ${a.model} · ${formatDateTime(a.createdAt)}',
                style: const TextStyle(color: Palette.textDim, fontSize: 12),
              ),
              const SizedBox(height: 8),
              SelectableText(a.summary, key: const ValueKey('ai-summary')),
              const SizedBox(height: 12),
              const Text('Где теряется больше всего', style: TextStyle(fontWeight: FontWeight.w600)),
              for (final (i, l) in a.topLosses.indexed)
                ListTile(
                  dense: true,
                  contentPadding: EdgeInsets.zero,
                  leading: CircleAvatar(radius: 12, child: Text('${i + 1}')),
                  title: Text('${l.segment} · −${l.timeLostS.toStringAsFixed(3)} с'),
                  subtitle: Text(l.reason),
                  onTap: () => widget.onSegment?.call(l.segment),
                ),
              const SizedBox(height: 8),
              const Text('Советы по поворотам', style: TextStyle(fontWeight: FontWeight.w600)),
              for (final c in a.corners)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 3),
                  child: InkWell(
                    onTap: () => widget.onSegment?.call(c.segment),
                    child: Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(
                            text: '${c.segment}: ',
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                          TextSpan(text: c.advice),
                        ],
                      ),
                    ),
                  ),
                ),
            ],
            const Divider(height: 24),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    key: const ValueKey('ai-question'),
                    controller: _question,
                    enabled: s.lapId != null,
                    decoration: const InputDecoration(labelText: 'Вопрос по кругу', isDense: true),
                    onSubmitted: (q) => widget.controller.ask(q),
                  ),
                ),
                const SizedBox(width: 8),
                OutlinedButton(
                  key: const ValueKey('ai-ask'),
                  onPressed: s.busy || s.lapId == null ? null : () => widget.controller.ask(_question.text),
                  child: const Text('Спросить'),
                ),
              ],
            ),
            if (s.questionFailure case final f?)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(aiFailureText(f), style: const TextStyle(color: Palette.red)),
              ),
            if (s.questionAnswer case final text?)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: SelectableText(text, key: const ValueKey('ai-answer')),
              ),
          ],
        ),
      ),
    ),
  );
}
