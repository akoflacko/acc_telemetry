import 'package:acc_desktop/src/rust/api/engine.dart' as rust;
import 'package:acc_desktop/src/rust/api/game.dart' as rust;
import 'package:acc_desktop/src/rust/api/settings.dart' as rust;

/// Settings stored by the Rust core (`SQLite`) and API keys (OS keyring).
abstract interface class SettingsDataSource {
  Future<rust.EngineSettings> load();
  Future<void> save(rust.EngineSettings settings);
  Future<rust.AnalysisSettingsDto> loadAnalysis();
  Future<void> saveAnalysis(rust.AnalysisSettingsDto settings);
  Future<rust.AiSettingsDto> loadAi();
  Future<void> saveAi({required String provider, required String model, required String baseUrl});
  Future<void> selectAiProvider(String provider);
  Future<void> setApiKey(String provider, String key);
  Future<void> clearApiKey(String provider);
  Future<rust.GameDirDto> gameDir();

  /// [path] null = find it through Steam again.
  Future<rust.GameDirDto> setGameDir(String? path);
}

final class FrbSettingsDataSource implements SettingsDataSource {
  const FrbSettingsDataSource();

  @override
  Future<rust.EngineSettings> load() => rust.loadSettings();

  @override
  Future<void> save(rust.EngineSettings settings) => rust.saveSettings(settings: settings);

  @override
  Future<rust.AnalysisSettingsDto> loadAnalysis() => rust.loadAnalysisSettings();

  @override
  Future<void> saveAnalysis(rust.AnalysisSettingsDto settings) => rust.saveAnalysisSettings(settings: settings);

  @override
  Future<rust.AiSettingsDto> loadAi() => rust.loadAiSettings();

  @override
  Future<void> saveAi({required String provider, required String model, required String baseUrl}) =>
      rust.saveAiSettings(provider: provider, model: model, baseUrl: baseUrl);

  @override
  Future<void> selectAiProvider(String provider) => rust.selectAiProvider(provider: provider);

  @override
  Future<void> setApiKey(String provider, String key) => rust.setApiKey(provider: provider, key: key);

  @override
  Future<void> clearApiKey(String provider) => rust.clearApiKey(provider: provider);

  @override
  Future<rust.GameDirDto> gameDir() => rust.gameDir();

  @override
  Future<rust.GameDirDto> setGameDir(String? path) => rust.setGameDir(path: path);
}
