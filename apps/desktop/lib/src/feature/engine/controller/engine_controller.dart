import 'dart:async';

import 'package:acc_desktop/src/feature/engine/domain/engine.dart';
import 'package:acc_desktop/src/feature/engine/service/engine_service.dart';
import 'package:control/control.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'engine_controller.freezed.dart';

/// What the home screen shows.
@freezed
abstract class EngineViewState with _$EngineViewState {
  const factory EngineViewState({
    @Default(EngineStatus()) EngineStatus status,

    /// null until live data arrived.
    LiveTelemetry? live,

    /// A start/stop failure to show once.
    String? error,
  }) = _EngineViewState;
}

/// Starts and stops the engine and follows its status and live data.
/// Droppable: repeated clicks on start/stop while one runs are ignored.
final class EngineController extends StateController<EngineViewState> with DroppableControllerHandler {
  EngineController({required EngineService service})
    : _service = service,
      super(initialState: const EngineViewState()) {
    _subscriptions = [
      service.status.listen((status) {
        setState(
          state.copyWith(
            status: status,
            // Live data is meaningless once the engine left the live state.
            live: status.state == EngineState.live ? state.live : null,
          ),
        );
      }),
      service.live.listen((live) => setState(state.copyWith(live: live))),
    ];
  }

  final EngineService _service;
  late final List<StreamSubscription<Object?>> _subscriptions;

  void start() => handle(
    () async {
      setState(state.copyWith(error: null));
      await _service.start();
    },
    error: (e, _) async => setState(state.copyWith(error: '$e')),
    name: 'start',
  );

  void stop() => handle(_service.stop, name: 'stop');

  @override
  void dispose() {
    for (final s in _subscriptions) {
      s.cancel().ignore();
    }
    super.dispose();
  }
}
