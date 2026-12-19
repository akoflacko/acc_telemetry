import 'dart:io';

import 'package:acc_desktop/src/feature/ai/data/ai_datasource.dart';
import 'package:acc_desktop/src/feature/ai/data/ai_repository.dart';
import 'package:acc_desktop/src/feature/ai/service/ai_service.dart';
import 'package:acc_desktop/src/feature/engine/data/core_datasource.dart';
import 'package:acc_desktop/src/feature/engine/data/engine_datasource.dart';
import 'package:acc_desktop/src/feature/engine/data/engine_repository.dart';
import 'package:acc_desktop/src/feature/engine/service/engine_service.dart';
import 'package:acc_desktop/src/feature/laps/data/analysis_repository.dart';
import 'package:acc_desktop/src/feature/laps/data/laps_datasource.dart';
import 'package:acc_desktop/src/feature/laps/data/laps_repository.dart';
import 'package:acc_desktop/src/feature/laps/service/laps_service.dart';
import 'package:acc_desktop/src/feature/settings/data/settings_datasource.dart';
import 'package:acc_desktop/src/feature/settings/data/settings_repository.dart';
import 'package:acc_desktop/src/feature/settings/service/preferences_service.dart';
import 'package:flutter/widgets.dart';
import 'package:path_provider/path_provider.dart';

/// Application-wide objects, built once in `main` and handed down the tree
/// by [DependenciesScope]. Plain constructor injection, no service locator.
final class Dependencies {
  Dependencies({
    required this.engineService,
    required this.lapsService,
    required this.aiService,
    required this.preferencesService,
  });

  /// Wires DataSource -> Repository -> Service over the given data sources.
  factory Dependencies.wire({
    required EngineDataSource engine,
    required SettingsDataSource settings,
    required LapsDataSource laps,
    required AiDataSource ai,
  }) {
    final settingsRepository = SettingsRepositoryImpl(settings);
    return Dependencies(
      engineService: EngineService(engine: EngineRepositoryImpl(engine), settings: settingsRepository),
      lapsService: LapsService(
        laps: LapsRepositoryImpl(laps),
        analysis: AnalysisRepositoryImpl(laps),
        settings: settingsRepository,
      ),
      aiService: AiService(ai: AiRepositoryImpl(ai)),
      preferencesService: PreferencesService(settings: settingsRepository),
    );
  }

  /// Production: loads the Rust library and opens the database.
  static Future<Dependencies> initialize() async {
    final dir = await getApplicationSupportDirectory();
    await dir.create(recursive: true);
    await CoreDataSource.initialize(databasePath: '${dir.path}${Platform.pathSeparator}acc_telemetry.sqlite');
    return Dependencies.wire(
      engine: const FrbEngineDataSource(),
      settings: const FrbSettingsDataSource(),
      laps: const FrbLapsDataSource(),
      ai: const FrbAiDataSource(),
    );
  }

  final EngineService engineService;
  final LapsService lapsService;
  final AiService aiService;
  final PreferencesService preferencesService;
}

/// Provides [Dependencies] to the widget tree.
class DependenciesScope extends InheritedWidget {
  const DependenciesScope({required this.dependencies, required super.child, super.key});

  final Dependencies dependencies;

  /// Does not subscribe [context] (dependencies never change): safe in `initState`.
  static Dependencies of(BuildContext context) {
    final scope = context.getInheritedWidgetOfExactType<DependenciesScope>();
    assert(scope != null, 'No DependenciesScope above $context');
    return scope!.dependencies;
  }

  @override
  bool updateShouldNotify(DependenciesScope oldWidget) => !identical(dependencies, oldWidget.dependencies);
}
