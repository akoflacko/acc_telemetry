import 'dart:io';

import 'package:acc_desktop/src/feature/engine/data/core_datasource.dart';
import 'package:acc_desktop/src/feature/engine/data/engine_datasource.dart';
import 'package:acc_desktop/src/feature/engine/data/engine_repository.dart';
import 'package:acc_desktop/src/feature/engine/service/engine_service.dart';
import 'package:acc_desktop/src/feature/settings/data/settings_datasource.dart';
import 'package:acc_desktop/src/feature/settings/data/settings_repository.dart';
import 'package:flutter/widgets.dart';
import 'package:path_provider/path_provider.dart';

/// Application-wide objects, built once in `main` and handed down the tree
/// by [DependenciesScope]. Plain constructor injection, no service locator.
final class Dependencies {
  Dependencies({required this.engineService});

  /// Production wiring: loads the Rust library, opens the database,
  /// builds DataSource -> Repository -> Service.
  static Future<Dependencies> initialize() async {
    final dir = await getApplicationSupportDirectory();
    await dir.create(recursive: true);
    await CoreDataSource.initialize(databasePath: '${dir.path}${Platform.pathSeparator}acc_telemetry.sqlite');
    return Dependencies(
      engineService: EngineService(
        engine: EngineRepositoryImpl(const FrbEngineDataSource()),
        settings: SettingsRepositoryImpl(const FrbSettingsDataSource()),
      ),
    );
  }

  final EngineService engineService;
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
