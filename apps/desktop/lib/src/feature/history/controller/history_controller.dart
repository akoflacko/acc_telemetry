import 'package:acc_desktop/src/feature/laps/service/laps_service.dart';
import 'package:acc_shared/acc_shared.dart';
import 'package:control/control.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'history_controller.freezed.dart';

@freezed
abstract class HistoryState with _$HistoryState {
  const factory HistoryState({
    @Default(<TrackCar>[]) List<TrackCar> pairs,

    /// null = all tracks and cars.
    TrackCar? filter,
    @Default(false) bool cleanOnly,
    @Default(<Session>[]) List<Session> sessions,
    @Default(<int, List<Lap>>{}) Map<int, List<Lap>> laps,
    Progress? progress,

    /// Segment shown on the per-corner progress chart.
    int? segment,
    @Default(true) bool loading,
    String? error,
  }) = _HistoryState;

  const HistoryState._();

  List<Session> get visibleSessions => [
    for (final s in sessions)
      if (filter == null || (s.track == filter!.track && s.carModel == filter!.carModel))
        if (s.source != 'import') s,
  ];

  List<Lap> lapsOf(int sessionId) => [
    for (final l in laps[sessionId] ?? const <Lap>[])
      if (!cleanOnly || l.flags.isClean) l,
  ];
}

/// Sessions and laps with filters, progress of the best time per day and per
/// corner. Droppable: a reload while one runs is skipped.
final class HistoryController extends StateController<HistoryState> with DroppableControllerHandler {
  HistoryController({required LapsService service}) : _service = service, super(initialState: const HistoryState());

  final LapsService _service;

  void load() => handle(
    () async {
      setState(state.copyWith(loading: true, error: null));
      final pairs = await _service.pairs();
      final filter = state.filter ?? await _service.currentPair();
      final sessions = await _service.sessions();
      final laps = <int, List<Lap>>{for (final s in sessions) s.id: await _service.sessionLaps(s.id)};
      final progress = filter == null ? null : await _service.progress(filter);
      setState(
        state.copyWith(
          pairs: pairs,
          filter: filter,
          sessions: sessions,
          laps: laps,
          progress: progress,
          loading: false,
        ),
      );
    },
    error: (e, _) async => setState(state.copyWith(loading: false, error: '$e')),
    name: 'load',
  );

  void setFilter(TrackCar? filter) => handle(() async {
    setState(state.copyWith(filter: filter, segment: null));
    setState(state.copyWith(progress: filter == null ? null : await _service.progress(filter)));
  }, name: 'setFilter');

  void setCleanOnly(bool value) => handle(() async => setState(state.copyWith(cleanOnly: value)), name: 'cleanOnly');

  void setSegment(int? index) => handle(() async => setState(state.copyWith(segment: index)), name: 'segment');
}
