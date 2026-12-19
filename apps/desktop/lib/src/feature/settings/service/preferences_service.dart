import 'package:acc_desktop/src/feature/settings/data/settings_repository.dart';
import 'package:acc_desktop/src/feature/settings/domain/game_folder.dart';
import 'package:acc_shared/acc_shared.dart';

/// Analysis and AI preferences, with validation.
final class PreferencesService {
  PreferencesService({required SettingsRepository settings}) : _settings = settings;

  final SettingsRepository _settings;

  Future<AnalysisSettings> analysis() => _settings.loadAnalysis();
  Future<AiSettings> ai() => _settings.loadAi();

  static String? validateAnalysis(AnalysisSettings s) {
    if (s.pressureLow <= 0 || s.pressureHigh <= s.pressureLow) return 'Окно давления: нижняя граница меньше верхней';
    if (s.gridPoints < 100 || s.gridPoints > 20000) return 'Точек сетки: 100–20000';
    return null;
  }

  static String? validateAi(AiSettings s) {
    if (s.model.trim().isEmpty) return 'Укажите модель';
    final url = Uri.tryParse(s.baseUrl.trim());
    if (url == null || !(url.scheme == 'http' || url.scheme == 'https') || url.host.isEmpty) {
      return 'Адрес API должен начинаться с http:// или https://';
    }
    return null;
  }

  Future<void> saveAnalysis(AnalysisSettings s) async {
    final error = validateAnalysis(s);
    if (error != null) throw ArgumentError(error);
    await _settings.saveAnalysis(s);
  }

  Future<void> saveAi(AiSettings s) async {
    final error = validateAi(s);
    if (error != null) throw ArgumentError(error);
    await _settings.saveAi(s.copyWith(model: s.model.trim(), baseUrl: s.baseUrl.trim()));
  }

  /// Activates [provider] with its saved model and base URL.
  Future<void> selectProvider(AiProvider provider) => _settings.selectAiProvider(provider);

  Future<void> setApiKey(AiProvider provider, String key) {
    if (key.trim().isEmpty) throw ArgumentError('Ключ пустой');
    return _settings.setApiKey(provider, key.trim());
  }

  Future<void> clearApiKey(AiProvider provider) => _settings.clearApiKey(provider);

  Future<GameFolder> gameFolder() => _settings.gameFolder();
  Future<GameFolder> setGameFolder(String? path) => _settings.setGameFolder(path);
}
