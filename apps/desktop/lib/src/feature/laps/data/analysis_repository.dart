import 'package:acc_desktop/src/feature/laps/data/laps_datasource.dart';
import 'package:acc_desktop/src/feature/laps/data/laps_mapper.dart';
import 'package:acc_shared/acc_shared.dart';

/// Lap analysis computed by the Rust core.
abstract interface class AnalysisRepository {
  Future<Overview> overview(TrackCar pair);

  /// [referenceId] null = the configured reference.
  Future<LapAnalysis> analyze(int lapId, {int? referenceId});
  Future<Progress> progress(TrackCar pair);

  /// Track edges and the best lap, to show around the live car.
  Future<LiveTrack> liveTrack(TrackCar pair);
}

final class AnalysisRepositoryImpl implements AnalysisRepository {
  AnalysisRepositoryImpl(this._source);

  final LapsDataSource _source;

  @override
  Future<Overview> overview(TrackCar pair) async =>
      LapsMapper.overview(await _source.overview(pair.track, pair.carModel));

  @override
  Future<LapAnalysis> analyze(int lapId, {int? referenceId}) async =>
      LapsMapper.analysis(await _source.analyze(lapId, referenceId));

  @override
  Future<Progress> progress(TrackCar pair) async =>
      LapsMapper.progress(await _source.progress(pair.track, pair.carModel));

  @override
  Future<LiveTrack> liveTrack(TrackCar pair) async =>
      LapsMapper.liveTrack(await _source.liveTrack(pair.track, pair.carModel));
}
