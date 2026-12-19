import 'package:acc_desktop/src/feature/engine/domain/engine.dart';
import 'package:acc_desktop/src/feature/engine/service/engine_service.dart';
import 'package:acc_desktop/src/feature/laps/service/laps_service.dart';
import 'package:acc_desktop/src/feature/settings/domain/game_folder.dart';
import 'package:acc_desktop/src/feature/settings/service/preferences_service.dart';
import 'package:acc_shared/acc_shared.dart';
import 'package:control/control.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'settings_controller.freezed.dart';

@freezed
sealed class SettingsState with _$SettingsState {
  const factory SettingsState.loading() = SettingsLoading;
  const factory SettingsState.ready({
    required EngineSettings engine,
    required AnalysisSettings analysis,
    required AiSettings ai,
    @Default(GameFolder()) GameFolder game,
    @Default(<TrackCar>[]) List<TrackCar> pairs,
    @Default(<Lap>[]) List<Lap> referenceLaps,
    @Default(false) bool saving,
    String? error,

    /// What was saved last, e.g. "Движок перезапущен".
    String? saved,
  }) = SettingsReady;
}

/// Loads and applies settings. Sequential: saves run in order.
final class SettingsController extends StateController<SettingsState> with SequentialControllerHandler {
  SettingsController({
    required EngineService engine,
    required PreferencesService preferences,
    required LapsService laps,
  }) : _engine = engine,
       _preferences = preferences,
       _laps = laps,
       super(initialState: const SettingsState.loading());

  final EngineService _engine;
  final PreferencesService _preferences;
  final LapsService _laps;

  SettingsReady? get _ready => switch (state) {
    final SettingsReady r => r,
    SettingsLoading() => null,
  };

  Future<void> _fail(Object e, StackTrace _) async {
    final r = _ready;
    final message = e is ArgumentError ? '${e.message}' : '$e';
    setState(
      r == null
          ? SettingsState.ready(
              engine: const EngineSettings(),
              analysis: const AnalysisSettings(),
              ai: const AiSettings(),
              error: message,
            )
          : r.copyWith(saving: false, error: message, saved: null),
    );
  }

  Future<List<Lap>> _references(AnalysisSettings a, List<TrackCar> pairs) async {
    final pair = a.track != null && a.carModel != null
        ? TrackCar(track: a.track!, carModel: a.carModel!)
        : pairs.firstOrNull;
    return pair == null ? const [] : _laps.referenceCandidates(pair);
  }

  void load() => handle(
    () async {
      final pairs = await _laps.pairs();
      final analysis = await _preferences.analysis();
      setState(
        SettingsState.ready(
          engine: await _engine.settings(),
          analysis: analysis,
          ai: await _preferences.ai(),
          game: await _preferences.gameFolder(),
          pairs: pairs,
          referenceLaps: await _references(analysis, pairs),
        ),
      );
    },
    error: _fail,
    name: 'load',
  );

  /// Validates, saves and restarts the engine.
  void applyEngine(EngineSettings settings) => handle(
    () async {
      final r = _ready!;
      final error = EngineSettings.validatePort(settings.wsPort) ?? EngineSettings.validateRate(settings.recordRateHz);
      if (error != null) return setState(r.copyWith(error: error, saved: null));
      setState(r.copyWith(engine: settings, saving: true, error: null, saved: null));
      await _engine.applySettings(settings);
      setState(_ready!.copyWith(saving: false, saved: 'Сохранено, движок перезапущен'));
    },
    error: _fail,
    name: 'applyEngine',
  );

  void applyAnalysis(AnalysisSettings settings) => handle(
    () async {
      final r = _ready!;
      final error = PreferencesService.validateAnalysis(settings);
      if (error != null) return setState(r.copyWith(error: error, saved: null));
      setState(r.copyWith(analysis: settings, saving: true, error: null, saved: null));
      await _preferences.saveAnalysis(settings);
      setState(
        _ready!.copyWith(
          saving: false,
          saved: 'Настройки анализа сохранены',
          referenceLaps: await _references(settings, r.pairs),
        ),
      );
    },
    error: _fail,
    name: 'applyAnalysis',
  );

  void applyAi(AiSettings settings) => handle(
    () async {
      final r = _ready!;
      final error = PreferencesService.validateAi(settings);
      if (error != null) return setState(r.copyWith(error: error, saved: null));
      setState(r.copyWith(saving: true, error: null, saved: null));
      await _preferences.saveAi(settings);
      setState(_ready!.copyWith(ai: await _preferences.ai(), saving: false, saved: 'Настройки ИИ сохранены'));
    },
    error: _fail,
    name: 'applyAi',
  );

  /// Switching the provider shows its saved model, URL and key state.
  void switchProvider(AiProvider provider) => handle(
    () async {
      final r = _ready!;
      await _preferences.selectProvider(provider);
      setState(r.copyWith(ai: await _preferences.ai(), error: null, saved: null));
    },
    error: _fail,
    name: 'switchProvider',
  );

  void setApiKey(String key) => handle(
    () async {
      final r = _ready!;
      await _preferences.setApiKey(r.ai.provider, key);
      setState(r.copyWith(ai: await _preferences.ai(), error: null, saved: 'Ключ сохранён в системном хранилище'));
    },
    error: _fail,
    name: 'setApiKey',
  );

  void clearApiKey() => handle(
    () async {
      final r = _ready!;
      await _preferences.clearApiKey(r.ai.provider);
      setState(r.copyWith(ai: await _preferences.ai(), error: null, saved: 'Ключ удалён'));
    },
    error: _fail,
    name: 'clearApiKey',
  );

  /// Chooses the ACC folder; null = find it through Steam.
  void setGameFolder(String? path) => handle(
    () async {
      final r = _ready!;
      final game = await _preferences.setGameFolder(path);
      setState(r.copyWith(game: game, error: null, saved: 'Папка игры сохранена'));
    },
    error: _fail,
    name: 'setGameFolder',
  );
}
