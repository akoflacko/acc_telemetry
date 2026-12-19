import 'package:acc_desktop/src/feature/engine/domain/engine.dart';
import 'package:acc_desktop/src/feature/settings/data/settings_datasource.dart';
import 'package:acc_desktop/src/feature/settings/domain/game_folder.dart';
import 'package:acc_desktop/src/rust/api/engine.dart' as rust;
import 'package:acc_desktop/src/rust/api/game.dart' as rust;
import 'package:acc_desktop/src/rust/api/settings.dart' as rust;
import 'package:acc_shared/acc_shared.dart';

/// Persisted user settings.
abstract interface class SettingsRepository {
  Future<EngineSettings> load();
  Future<void> save(EngineSettings settings);
  Future<AnalysisSettings> loadAnalysis();
  Future<void> saveAnalysis(AnalysisSettings settings);
  Future<AiSettings> loadAi();
  Future<void> saveAi(AiSettings settings);
  Future<void> selectAiProvider(AiProvider provider);
  Future<void> setApiKey(AiProvider provider, String key);
  Future<void> clearApiKey(AiProvider provider);
  Future<GameFolder> gameFolder();

  /// [path] null = find it through Steam again.
  Future<GameFolder> setGameFolder(String? path);
}

final class SettingsRepositoryImpl implements SettingsRepository {
  SettingsRepositoryImpl(this._source);

  final SettingsDataSource _source;

  @override
  Future<EngineSettings> load() async {
    final s = await _source.load();
    return EngineSettings(wsPort: s.wsPort, mock: s.mock, recordRateHz: s.recordRateHz);
  }

  @override
  Future<void> save(EngineSettings settings) => _source.save(
    rust.EngineSettings(wsPort: settings.wsPort, mock: settings.mock, recordRateHz: settings.recordRateHz),
  );

  @override
  Future<AnalysisSettings> loadAnalysis() async {
    final s = await _source.loadAnalysis();
    return AnalysisSettings(
      track: s.track,
      carModel: s.carModel,
      reference: switch (s.reference) {
        rust.ReferenceDto_Best() => const ReferenceChoice.best(),
        rust.ReferenceDto_Lap(:final lapId) => ReferenceChoice.lap(lapId),
      },
      pressureLow: s.pressureLow,
      pressureHigh: s.pressureHigh,
      gridPoints: s.gridPoints,
    );
  }

  @override
  Future<void> saveAnalysis(AnalysisSettings s) => _source.saveAnalysis(
    rust.AnalysisSettingsDto(
      track: s.track,
      carModel: s.carModel,
      reference: switch (s.reference) {
        ReferenceBest() => const rust.ReferenceDto.best(),
        ReferenceLap(:final lapId) => rust.ReferenceDto.lap(lapId: lapId),
      },
      pressureLow: s.pressureLow,
      pressureHigh: s.pressureHigh,
      gridPoints: s.gridPoints,
    ),
  );

  @override
  Future<AiSettings> loadAi() async {
    final s = await _source.loadAi();
    return AiSettings(provider: AiProvider.fromId(s.provider), model: s.model, baseUrl: s.baseUrl, hasKey: s.hasKey);
  }

  @override
  Future<void> saveAi(AiSettings s) => _source.saveAi(provider: s.provider.id, model: s.model, baseUrl: s.baseUrl);

  @override
  Future<void> selectAiProvider(AiProvider provider) => _source.selectAiProvider(provider.id);

  @override
  Future<void> setApiKey(AiProvider provider, String key) => _source.setApiKey(provider.id, key);

  @override
  Future<void> clearApiKey(AiProvider provider) => _source.clearApiKey(provider.id);

  static GameFolder _folder(rust.GameDirDto d) => GameFolder(path: d.path, custom: d.custom, tracks: d.tracks);

  @override
  Future<GameFolder> gameFolder() async => _folder(await _source.gameDir());

  @override
  Future<GameFolder> setGameFolder(String? path) async => _folder(await _source.setGameDir(path));
}
