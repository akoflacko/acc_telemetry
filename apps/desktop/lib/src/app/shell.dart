import 'package:acc_desktop/src/app/dependencies.dart';
import 'package:acc_desktop/src/core/palette.dart';
import 'package:acc_desktop/src/core/selected.dart';
import 'package:acc_desktop/src/feature/engine/controller/engine_controller.dart';
import 'package:acc_desktop/src/feature/engine/widget/home_screen.dart';
import 'package:acc_desktop/src/feature/engine/widget/status_view.dart';
import 'package:acc_desktop/src/feature/settings/controller/settings_controller.dart';
import 'package:acc_desktop/src/feature/settings/widget/settings_screen.dart';
import 'package:flutter/material.dart';

/// Navigation rail + the selected screen. Owns the app-wide controllers and
/// starts the engine with the saved settings on launch.
class Shell extends StatefulWidget {
  const Shell({this.autoStart = true, super.key});

  final bool autoStart;

  @override
  State<Shell> createState() => _ShellState();
}

class _ShellState extends State<Shell> {
  late final EngineController _engine = EngineController(service: DependenciesScope.of(context).engineService);
  late final SettingsController _settings = SettingsController(service: DependenciesScope.of(context).engineService)
    ..load();
  int _index = 0;

  @override
  void initState() {
    super.initState();
    if (widget.autoStart) _engine.start();
  }

  @override
  void dispose() {
    _engine.dispose();
    _settings.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: Row(
      children: [
        NavigationRail(
          selectedIndex: _index,
          onDestinationSelected: (i) => setState(() => _index = i),
          labelType: NavigationRailLabelType.all,
          backgroundColor: Palette.panel,
          leading: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Selected<EngineViewState, (Color, String)>(
              controller: _engine,
              selector: (s) => accLabel(s.status),
              builder: (_, v) => Tooltip(
                message: v.$2,
                child: Icon(Icons.sensors, color: v.$1),
              ),
            ),
          ),
          destinations: const [
            NavigationRailDestination(icon: Icon(Icons.dashboard_outlined), label: Text('Главная')),
            NavigationRailDestination(icon: Icon(Icons.settings_outlined), label: Text('Настройки')),
          ],
        ),
        const VerticalDivider(width: 1, color: Palette.panelBorder),
        Expanded(
          child: IndexedStack(
            index: _index,
            children: [
              HomeScreen(controller: _engine),
              SettingsScreen(controller: _settings),
            ],
          ),
        ),
      ],
    ),
  );
}
