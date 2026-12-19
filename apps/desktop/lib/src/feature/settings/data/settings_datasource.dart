import 'package:acc_desktop/src/rust/api/engine.dart' as rust;

/// Settings stored by the Rust core in SQLite.
abstract interface class SettingsDataSource {
  Future<rust.EngineSettings> load();
  Future<void> save(rust.EngineSettings settings);
}

final class FrbSettingsDataSource implements SettingsDataSource {
  const FrbSettingsDataSource();

  @override
  Future<rust.EngineSettings> load() => rust.loadSettings();

  @override
  Future<void> save(rust.EngineSettings settings) => rust.saveSettings(settings: settings);
}
