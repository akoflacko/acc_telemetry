import 'dart:async';

import 'package:acc_desktop/src/feature/laps/service/laps_service.dart';
import 'package:acc_shared/acc_shared.dart';
import 'package:control/control.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'track_controller.freezed.dart';

@freezed
abstract class TrackState with _$TrackState {
  const factory TrackState({
    TrackCar? pair,
    @Default(<Lap>[]) List<Lap> laps,
    @Default(<Lap>[]) List<Lap> references,
    int? lapId,

    /// null = the configured reference (own best by default).
    int? referenceId,
    LapAnalysis? analysis,

    /// Index into `analysis.segments`.
    int? selectedSegment,
    @Default(false) bool loading,
    String? error,

    /// One-off message (saved, exported, import warning).
    String? notice,
  }) = _TrackState;

  const TrackState._();

  SegmentResult? get segment => switch ((analysis, selectedSegment)) {
    (final a?, final i?) when i < a.segments.length => a.segments[i],
    _ => null,
  };
}

/// Lap against reference on the track screen. Sequential: selections and
/// edits apply in the order they were made.
final class TrackController extends StateController<TrackState> with SequentialControllerHandler {
  TrackController({required LapsService service}) : _service = service, super(initialState: const TrackState()) {
    _events = service.events.listen((e) {
      if (e is LapEventLapSaved) _reloadLists();
    });
  }

  final LapsService _service;
  late final StreamSubscription<LapEvent> _events;

  /// Default lap to show: the newest clean lap, else the newest with a time.
  static Lap? _defaultLap(List<Lap> laps) =>
      laps.where((l) => l.lapTime != null && l.flags.isClean).firstOrNull ??
      laps.where((l) => l.lapTime != null).firstOrNull ??
      laps.firstOrNull;

  void load() => handle(
    () async {
      setState(state.copyWith(loading: true, error: null));
      final pair = await _service.currentPair();
      if (pair == null) {
        setState(const TrackState());
        return;
      }
      final laps = await _service.laps(pair);
      final references = await _service.referenceCandidates(pair);
      final keep = laps.any((l) => l.id == state.lapId) && pair == state.pair;
      final lapId = keep ? state.lapId : _defaultLap(laps)?.id;
      setState(state.copyWith(pair: pair, laps: laps, references: references, lapId: lapId));
      await _analyze();
    },
    error: _fail,
    name: 'load',
  );

  void _reloadLists() => handle(() async {
    final pair = state.pair;
    if (pair == null) return;
    setState(state.copyWith(laps: await _service.laps(pair), references: await _service.referenceCandidates(pair)));
  }, name: 'reloadLists');

  Future<void> _analyze() async {
    final lapId = state.lapId;
    if (lapId == null) {
      setState(state.copyWith(analysis: null, loading: false));
      return;
    }
    setState(state.copyWith(loading: true));
    final analysis = await _service.analyze(lapId, referenceId: state.referenceId);
    final keepSegment = state.selectedSegment != null && state.selectedSegment! < analysis.segments.length;
    setState(
      state.copyWith(analysis: analysis, loading: false, selectedSegment: keepSegment ? state.selectedSegment : null),
    );
  }

  Future<void> _fail(Object e, StackTrace _) async => setState(state.copyWith(loading: false, error: '$e'));

  void selectLap(int lapId) => handle(
    () async {
      setState(state.copyWith(lapId: lapId, error: null));
      await _analyze();
    },
    error: _fail,
    name: 'selectLap',
  );

  /// [referenceId] null = the configured reference.
  void selectReference(int? referenceId) => handle(
    () async {
      setState(state.copyWith(referenceId: referenceId, error: null));
      await _analyze();
    },
    error: _fail,
    name: 'selectReference',
  );

  /// Selects a segment (highlighted on the map and the charts); null clears.
  void selectSegment(int? index) => handle(() async {
    setState(state.copyWith(selectedSegment: index == state.selectedSegment ? null : index));
  }, name: 'selectSegment');

  void saveNotes({String? setupName, String? note}) => handle(
    () async {
      final lapId = state.lapId;
      if (lapId == null) return;
      await _service.saveNotes(lapId, setupName: setupName, note: note);
      final pair = state.pair!;
      setState(state.copyWith(laps: await _service.laps(pair), notice: 'Заметки сохранены'));
    },
    error: _fail,
    name: 'saveNotes',
  );

  void export(String path) => handle(
    () async {
      final lapId = state.lapId;
      if (lapId == null) return;
      await _service.export(lapId, path);
      setState(state.copyWith(notice: 'Круг сохранён в $path'));
    },
    error: _fail,
    name: 'export',
  );

  /// Imports a reference lap and selects it as the reference.
  void import(String path) => handle(
    () async {
      final pair = state.pair;
      if (pair == null) return;
      final result = await _service.import(path, pair);
      setState(
        state.copyWith(
          references: await _service.referenceCandidates(pair),
          referenceId: result.lapId,
          notice: result.warning ?? 'Эталон импортирован',
        ),
      );
      await _analyze();
    },
    error: _fail,
    name: 'import',
  );

  void clearNotice() => handle(() async => setState(state.copyWith(notice: null, error: null)), name: 'clearNotice');

  @override
  void dispose() {
    _events.cancel().ignore();
    super.dispose();
  }
}
