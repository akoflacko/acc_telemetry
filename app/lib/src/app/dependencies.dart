import 'package:acc_dashboard/src/feature/connection/data/connection_settings_datasource.dart';
import 'package:acc_dashboard/src/feature/connection/data/connection_settings_repository.dart';
import 'package:acc_dashboard/src/feature/telemetry/data/telemetry_datasource.dart';
import 'package:acc_dashboard/src/feature/telemetry/data/telemetry_repository.dart';
import 'package:acc_dashboard/src/feature/telemetry/service/telemetry_service.dart';
import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Application-wide objects, built once in `main` and handed down the tree by
/// [DependenciesScope]. Plain constructor injection, no service locator.
final class Dependencies {
  Dependencies({required this.telemetryService});

  /// Production wiring: DataSource -> Repository -> Service.
  factory Dependencies.production() {
    final settings = ConnectionSettingsRepositoryImpl(PrefsConnectionSettingsDataSource(SharedPreferencesAsync()));
    final telemetry = TelemetryRepositoryImpl(WsTelemetryDataSource());
    return Dependencies(
      telemetryService: TelemetryService(telemetry: telemetry, settings: settings),
    );
  }

  final TelemetryService telemetryService;
}

/// Provides [Dependencies] to the widget tree.
class DependenciesScope extends InheritedWidget {
  const DependenciesScope({required this.dependencies, required super.child, super.key});

  final Dependencies dependencies;

  /// The dependencies of the closest scope. Does not subscribe [context] to
  /// changes (dependencies never change), so it is safe in `initState`.
  static Dependencies of(BuildContext context) {
    final scope = context.getInheritedWidgetOfExactType<DependenciesScope>();
    assert(scope != null, 'No DependenciesScope above $context');
    return scope!.dependencies;
  }

  @override
  bool updateShouldNotify(DependenciesScope oldWidget) => !identical(dependencies, oldWidget.dependencies);
}
