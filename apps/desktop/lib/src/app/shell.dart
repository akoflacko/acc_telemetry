import 'package:acc_desktop/src/app/dependencies.dart';
import 'package:acc_desktop/src/core/palette.dart';
import 'package:acc_desktop/src/core/selected.dart';
import 'package:acc_desktop/src/feature/ai/controller/ai_controller.dart';
import 'package:acc_desktop/src/feature/engine/controller/engine_controller.dart';
import 'package:acc_desktop/src/feature/engine/widget/home_screen.dart';
import 'package:acc_desktop/src/feature/engine/widget/status_view.dart';
import 'package:acc_desktop/src/feature/history/controller/history_controller.dart';
import 'package:acc_desktop/src/feature/history/widget/history_screen.dart';
import 'package:acc_desktop/src/feature/laps/controller/home_controller.dart';
import 'package:acc_desktop/src/feature/laps/controller/track_controller.dart';
import 'package:acc_desktop/src/feature/laps/widget/track_screen.dart';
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
  late final Dependencies _deps = DependenciesScope.of(context);
  late final EngineController _engine = EngineController(service: _deps.engineService);
  late final HomeController _home = HomeController(service: _deps.lapsService)..load();
  late final TrackController _track = TrackController(service: _deps.lapsService);
  late final HistoryController _history = HistoryController(service: _deps.lapsService);
  late final AiController _ai = AiController(service: _deps.aiService);
  late final SettingsController _settings = SettingsController(
    engine: _deps.engineService,
    preferences: _deps.preferencesService,
    laps: _deps.lapsService,
  );
  int _index = 0;

  @override
  void initState() {
    super.initState();
    if (widget.autoStart) _engine.start();
  }

  @override
  void dispose() {
    for (final c in [_engine, _home, _track, _history, _ai, _settings]) {
      c.dispose();
    }
    super.dispose();
  }

  /// Screens load when shown, so they reflect settings changed elsewhere.
  void _select(int i) {
    setState(() => _index = i);
    switch (i) {
      case 0:
        _home.load();
      case 1:
        _track.load();
      case 2:
        _history.load();
      case 3:
        _settings.load();
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: Row(
      children: [
        NavigationRail(
          selectedIndex: _index,
          onDestinationSelected: _select,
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
            NavigationRailDestination(icon: Icon(Icons.route_outlined), label: Text('Трасса')),
            NavigationRailDestination(icon: Icon(Icons.history), label: Text('История')),
            NavigationRailDestination(icon: Icon(Icons.settings_outlined), label: Text('Настройки')),
          ],
        ),
        const VerticalDivider(width: 1, color: Palette.panelBorder),
        Expanded(
          child: IndexedStack(
            index: _index,
            children: [
              // Hidden screens keep their state but run no animations.
              for (final (i, screen) in [
                HomeScreen(controller: _engine, home: _home),
                TrackScreen(controller: _track, ai: _ai),
                HistoryScreen(controller: _history),
                SettingsScreen(controller: _settings),
              ].indexed)
                TickerMode(enabled: i == _index, child: screen),
            ],
          ),
        ),
      ],
    ),
  );
}
