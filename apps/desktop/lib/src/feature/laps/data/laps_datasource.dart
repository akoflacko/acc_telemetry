import 'package:acc_desktop/src/rust/api/analysis.dart' as rust;
import 'package:acc_desktop/src/rust/api/game.dart' as rust;
import 'package:acc_desktop/src/rust/api/laps.dart' as rust;

/// Stored laps and their analysis, in the Rust core.
abstract interface class LapsDataSource {
  Future<List<rust.TrackCarDto>> pairs();
  Future<List<rust.SessionDto>> sessions(int limit);
  Future<List<rust.LapDto>> laps(rust.LapFilterDto filter);
  Future<void> setNotes(int lapId, String? setupName, String? note);
  Future<void> delete(int lapId);
  Future<void> export(int lapId, String path);
  Future<rust.ImportResultDto> import(String path, String track, String? carModel);
  Stream<rust.LapEventDto> events();
  Future<rust.OverviewDto> overview(String track, String carModel);
  Future<rust.LapAnalysisDto> analyze(int lapId, int? referenceId);
  Future<rust.ProgressDto> progress(String track, String carModel);
  Future<rust.LiveTrackDto> liveTrack(String track, String carModel);
}

final class FrbLapsDataSource implements LapsDataSource {
  const FrbLapsDataSource();

  @override
  Future<List<rust.TrackCarDto>> pairs() => rust.trackCarPairs();

  @override
  Future<List<rust.SessionDto>> sessions(int limit) => rust.listSessions(limit: limit);

  @override
  Future<List<rust.LapDto>> laps(rust.LapFilterDto filter) => rust.listLaps(filter: filter);

  @override
  Future<void> setNotes(int lapId, String? setupName, String? note) =>
      rust.setLapNotes(lapId: lapId, setupName: setupName, note: note);

  @override
  Future<void> delete(int lapId) => rust.deleteLap(lapId: lapId);

  @override
  Future<void> export(int lapId, String path) => rust.exportLap(lapId: lapId, path: path);

  @override
  Future<rust.ImportResultDto> import(String path, String track, String? carModel) =>
      rust.importLap(path: path, track: track, carModel: carModel);

  @override
  Stream<rust.LapEventDto> events() => rust.lapEventsStream();

  @override
  Future<rust.OverviewDto> overview(String track, String carModel) => rust.overview(track: track, carModel: carModel);

  @override
  Future<rust.LapAnalysisDto> analyze(int lapId, int? referenceId) =>
      rust.analyzeLap(lapId: lapId, referenceId: referenceId);

  @override
  Future<rust.ProgressDto> progress(String track, String carModel) => rust.progress(track: track, carModel: carModel);

  @override
  Future<rust.LiveTrackDto> liveTrack(String track, String carModel) =>
      rust.liveTrack(track: track, carModel: carModel);
}
