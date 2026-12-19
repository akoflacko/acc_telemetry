import 'package:acc_desktop/src/feature/engine/domain/engine.dart';
import 'package:acc_desktop/src/feature/settings/data/settings_datasource.dart';
import 'package:acc_desktop/src/rust/api/engine.dart' as rust;

/// Persisted user settings.
abstract interface class SettingsRepository {
  Future<EngineSettings> load();
  Future<void> save(EngineSettings settings);
}

final class SettingsRepositoryImpl implements SettingsRepository {
  SettingsRepositoryImpl(this._source);

  final SettingsDataSource _source;

  @override
  Future<EngineSettings> load() async {
    final s = await _source.load();
    return EngineSettings(wsPort: s.wsPort, mock: s.mock);
  }

  @override
  Future<void> save(EngineSettings settings) =>
      _source.save(rust.EngineSettings(wsPort: settings.wsPort, mock: settings.mock));
}
