import 'package:acc_desktop/src/feature/engine/data/engine_repository.dart';
import 'package:acc_desktop/src/feature/engine/domain/engine.dart';
import 'package:acc_desktop/src/feature/settings/data/settings_repository.dart';

/// Cross-repository logic: the engine always runs with the saved settings,
/// and changing the settings restarts it.
final class EngineService {
  EngineService({required EngineRepository engine, required SettingsRepository settings})
    : _engine = engine,
      _settings = settings;

  final EngineRepository _engine;
  final SettingsRepository _settings;

  Stream<EngineStatus> get status => _engine.status;
  Stream<LiveTelemetry> get live => _engine.live;

  Future<EngineSettings> settings() => _settings.load();

  /// Starts the engine with the saved settings.
  Future<void> start() async => _engine.start(await _settings.load());

  Future<void> stop() => _engine.stop();

  /// Saves [settings] and restarts the engine with them.
  Future<void> applySettings(EngineSettings settings) async {
    final error = EngineSettings.validatePort(settings.wsPort) ?? EngineSettings.validateRate(settings.recordRateHz);
    if (error != null) throw ArgumentError(error);
    await _settings.save(settings);
    await _engine.start(settings);
  }
}
