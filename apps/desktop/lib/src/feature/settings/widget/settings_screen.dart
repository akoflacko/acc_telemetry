import 'package:acc_desktop/src/core/palette.dart';
import 'package:acc_desktop/src/feature/engine/domain/engine.dart';
import 'package:acc_desktop/src/feature/settings/controller/settings_controller.dart';
import 'package:control/control.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Settings: phone WebSocket port and demo (mock) mode.
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({required this.controller, super.key});

  final SettingsController controller;

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final _port = TextEditingController();
  bool _mock = false;
  bool _filled = false;

  @override
  void dispose() {
    _port.dispose();
    super.dispose();
  }

  void _onState(BuildContext _, SettingsController _, SettingsState _, SettingsState current) {
    if (current case SettingsReady(:final settings) when !_filled) {
      _filled = true;
      setState(() {
        _port.text = '${settings.wsPort}';
        _mock = settings.mock;
      });
    }
  }

  void _apply() => widget.controller.apply(EngineSettings(wsPort: int.tryParse(_port.text) ?? 0, mock: _mock));

  @override
  Widget build(BuildContext context) => StateConsumer<SettingsController, SettingsState>(
    controller: widget.controller,
    listener: _onState,
    builder: (context, state, _) => ListView(
      padding: const EdgeInsets.all(24),
      children: [
        const Text('Настройки', style: TextStyle(fontSize: 26, fontWeight: FontWeight.w700)),
        const SizedBox(height: 16),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextField(
                key: const ValueKey('port'),
                controller: _port,
                enabled: state is SettingsReady,
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: const InputDecoration(
                  labelText: 'Порт WebSocket для телефона',
                  helperText: 'По умолчанию 9100',
                ),
              ),
              const SizedBox(height: 12),
              SwitchListTile(
                key: const ValueKey('mock'),
                value: _mock,
                onChanged: state is SettingsReady ? (v) => setState(() => _mock = v) : null,
                title: const Text('Демо-режим'),
                subtitle: const Text('Правдоподобная телеметрия без запущенной ACC'),
                contentPadding: EdgeInsets.zero,
              ),
              const SizedBox(height: 12),
              if (state case SettingsReady(:final error?))
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Text(error, style: const TextStyle(color: Palette.red)),
                ),
              if (state case SettingsReady(saved: true))
                const Padding(
                  padding: EdgeInsets.only(bottom: 12),
                  child: Text('Сохранено, движок перезапущен', style: TextStyle(color: Palette.green)),
                ),
              Align(
                alignment: Alignment.centerLeft,
                child: FilledButton(
                  key: const ValueKey('apply'),
                  onPressed: state is SettingsReady && !state.saving ? _apply : null,
                  child: const Text('Сохранить и перезапустить'),
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
