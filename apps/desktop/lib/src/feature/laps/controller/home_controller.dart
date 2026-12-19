import 'dart:async';

import 'package:acc_desktop/src/feature/laps/service/laps_service.dart';
import 'package:acc_shared/acc_shared.dart';
import 'package:control/control.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'home_controller.freezed.dart';

@freezed
abstract class HomeState with _$HomeState {
  const factory HomeState({
    @Default(<TrackCar>[]) List<TrackCar> pairs,
    TrackCar? pair,
    Overview? overview,

    /// Surroundings of the live car, for the pair being driven.
    LiveTrack? liveTrack,
    @Default(true) bool loading,
    String? error,

    /// The last recording event, shown as a notice.
    LapEvent? lastEvent,
  }) = _HomeState;
}

/// Best lap, theoretical best and last session of the current track + car.
/// Reloads when a lap is saved. Droppable: a reload while one runs is skipped.
final class HomeController extends StateController<HomeState> with DroppableControllerHandler {
  HomeController({required LapsService service}) : _service = service, super(initialState: const HomeState()) {
    _events = service.events.listen((event) {
      setState(state.copyWith(lastEvent: event));
      if (event case LapEventSessionStarted(:final track, :final carModel)) {
        _driving = TrackCar(track: track, carModel: carModel);
      }
      if (event is LapEventLapSaved || event is LapEventSessionStarted) load();
    });
  }

  final LapsService _service;
  late final StreamSubscription<LapEvent> _events;

  /// The pair of the running session.
  TrackCar? _driving;

  void load() => handle(
    () async {
      setState(state.copyWith(loading: true, error: null));
      final pairs = await _service.pairs();
      final pair = await _service.currentPair();
      final overview = pair == null ? null : await _service.overview(pair);
      setState(state.copyWith(pairs: pairs, pair: pair, overview: overview, loading: false));
      // A session that starts while this loads is dropped by the handler, so look again.
      for (TrackCar? loaded; _driving != null && loaded != _driving;) {
        loaded = _driving;
        setState(state.copyWith(liveTrack: await _service.liveTrack(loaded!)));
      }
    },
    error: (e, _) async => setState(state.copyWith(loading: false, error: '$e')),
    name: 'load',
  );

  void selectPair(TrackCar? pair) => handle(
    () async {
      setState(state.copyWith(loading: true));
      await _service.selectPair(pair);
      final current = await _service.currentPair();
      final overview = current == null ? null : await _service.overview(current);
      setState(state.copyWith(pair: current, overview: overview, loading: false));
    },
    error: (e, _) async => setState(state.copyWith(loading: false, error: '$e')),
    name: 'selectPair',
  );

  @override
  void dispose() {
    _events.cancel().ignore();
    super.dispose();
  }
}
