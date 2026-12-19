import 'package:acc_desktop/src/feature/engine/domain/engine.dart';
import 'package:acc_desktop/src/feature/engine/service/engine_service.dart';
import 'package:control/control.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'settings_controller.freezed.dart';

@freezed
sealed class SettingsState with _$SettingsState {
  const factory SettingsState.loading() = SettingsLoading;
  const factory SettingsState.ready(
    EngineSettings settings, {
    @Default(false) bool saving,
    String? error,
    @Default(false) bool saved,
  }) = SettingsReady;
}

/// Loads and applies settings. Sequential: saves run in order.
final class SettingsController extends StateController<SettingsState> with SequentialControllerHandler {
  SettingsController({required EngineService service})
    : _service = service,
      super(initialState: const SettingsState.loading());

  final EngineService _service;

  EngineSettings get _current => switch (state) {
    SettingsReady(:final settings) => settings,
    SettingsLoading() => const EngineSettings(),
  };

  void load() => handle(
    () async => setState(SettingsState.ready(await _service.settings())),
    error: (e, _) async => setState(SettingsState.ready(const EngineSettings(), error: '$e')),
    name: 'load',
  );

  /// Validates, saves and restarts the engine with [settings].
  void apply(EngineSettings settings) => handle(
    () async {
      final error = EngineSettings.validatePort(settings.wsPort);
      if (error != null) {
        setState(SettingsState.ready(_current, error: error));
        return;
      }
      setState(SettingsState.ready(settings, saving: true));
      await _service.applySettings(settings);
      setState(SettingsState.ready(settings, saved: true));
    },
    error: (e, _) async => setState(SettingsState.ready(settings, error: '$e')),
    name: 'apply',
  );
}
