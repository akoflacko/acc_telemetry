import 'package:acc_desktop/src/feature/laps/data/laps_datasource.dart';
import 'package:acc_desktop/src/feature/laps/data/laps_mapper.dart';
import 'package:acc_desktop/src/rust/api/laps.dart' as rust;
import 'package:acc_shared/acc_shared.dart';

/// Lap list filter.
class LapQuery {
  const LapQuery({this.track, this.carModel, this.sessionId, this.cleanOnly = false, this.ownOnly = false, this.limit});

  LapQuery.of(TrackCar pair, {bool cleanOnly = false, bool ownOnly = false})
    : this(track: pair.track, carModel: pair.carModel, cleanOnly: cleanOnly, ownOnly: ownOnly);

  final String? track;
  final String? carModel;
  final int? sessionId;
  final bool cleanOnly;
  final bool ownOnly;
  final int? limit;
}

/// Stored sessions and laps.
abstract interface class LapsRepository {
  Future<List<TrackCar>> pairs();
  Future<List<Session>> sessions({int limit = 200});
  Future<List<Lap>> laps(LapQuery query);
  Future<void> setNotes(int lapId, {String? setupName, String? note});
  Future<void> delete(int lapId);
  Future<void> export(int lapId, String path);

  /// Returns the new lap id and an optional warning (different car).
  Future<({int lapId, String? warning})> import(String path, TrackCar pair);
  Stream<LapEvent> get events;
}

final class LapsRepositoryImpl implements LapsRepository {
  LapsRepositoryImpl(this._source);

  final LapsDataSource _source;

  @override
  Future<List<TrackCar>> pairs() async => [for (final p in await _source.pairs()) LapsMapper.pair(p)];

  @override
  Future<List<Session>> sessions({int limit = 200}) async => [
    for (final s in await _source.sessions(limit)) LapsMapper.session(s),
  ];

  @override
  Future<List<Lap>> laps(LapQuery q) async => [
    for (final l in await _source.laps(
      rust.LapFilterDto(
        track: q.track,
        carModel: q.carModel,
        sessionId: q.sessionId,
        cleanOnly: q.cleanOnly,
        ownOnly: q.ownOnly,
        limit: q.limit,
      ),
    ))
      LapsMapper.lap(l),
  ];

  @override
  Future<void> setNotes(int lapId, {String? setupName, String? note}) => _source.setNotes(lapId, setupName, note);

  @override
  Future<void> delete(int lapId) => _source.delete(lapId);

  @override
  Future<void> export(int lapId, String path) => _source.export(lapId, path);

  @override
  Future<({int lapId, String? warning})> import(String path, TrackCar pair) async {
    final r = await _source.import(path, pair.track, pair.carModel);
    return (lapId: r.lapId, warning: r.warning);
  }

  @override
  late final Stream<LapEvent> events = _source.events().map(LapsMapper.event).asBroadcastStream();
}
