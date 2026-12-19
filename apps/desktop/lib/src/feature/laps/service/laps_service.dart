import 'package:acc_desktop/src/feature/laps/data/analysis_repository.dart';
import 'package:acc_desktop/src/feature/laps/data/laps_repository.dart';
import 'package:acc_desktop/src/feature/settings/data/settings_repository.dart';
import 'package:acc_shared/acc_shared.dart';

/// Cross-repository logic for laps:
/// * which track + car to show (chosen in the settings, else the latest);
/// * candidate reference laps (own clean laps and imported ones);
/// * imports land on the current pair.
final class LapsService {
  LapsService({
    required LapsRepository laps,
    required AnalysisRepository analysis,
    required SettingsRepository settings,
  }) : _laps = laps,
       _analysis = analysis,
       _settings = settings;

  final LapsRepository _laps;
  final AnalysisRepository _analysis;
  final SettingsRepository _settings;

  /// Recording events (refresh views when a lap is saved).
  Stream<LapEvent> get events => _laps.events;

  Future<List<TrackCar>> pairs() => _laps.pairs();

  /// The pair in the settings, else the most recent pair with laps.
  Future<TrackCar?> currentPair() async {
    final s = await _settings.loadAnalysis();
    final pairs = await _laps.pairs();
    if (s.track != null && s.carModel != null) {
      final chosen = TrackCar(track: s.track!, carModel: s.carModel!);
      if (pairs.contains(chosen)) return chosen;
    }
    return pairs.isEmpty ? null : pairs.first;
  }

  /// Makes [pair] the current one (null = follow the last session).
  Future<void> selectPair(TrackCar? pair) async {
    final s = await _settings.loadAnalysis();
    await _settings.saveAnalysis(s.copyWith(track: pair?.track, carModel: pair?.carModel));
  }

  Future<Overview> overview(TrackCar pair) => _analysis.overview(pair);

  /// Own laps of [pair], newest first.
  Future<List<Lap>> laps(TrackCar pair, {bool cleanOnly = false}) =>
      _laps.laps(LapQuery.of(pair, ownOnly: true, cleanOnly: cleanOnly));

  /// Laps that may serve as a reference: own clean laps of [pair] and every
  /// imported lap of the track.
  Future<List<Lap>> referenceCandidates(TrackCar pair) async {
    final own = await _laps.laps(LapQuery.of(pair, cleanOnly: true, ownOnly: true));
    final track = await _laps.laps(LapQuery(track: pair.track));
    return [...own, ...track.where((l) => l.imported)];
  }

  Future<LapAnalysis> analyze(int lapId, {int? referenceId}) => _analysis.analyze(lapId, referenceId: referenceId);

  Future<Progress> progress(TrackCar pair) => _analysis.progress(pair);

  Future<LiveTrack> liveTrack(TrackCar pair) => _analysis.liveTrack(pair);

  Future<List<Session>> sessions() => _laps.sessions();

  Future<List<Lap>> sessionLaps(int sessionId) => _laps.laps(LapQuery(sessionId: sessionId));

  Future<void> saveNotes(int lapId, {String? setupName, String? note}) =>
      _laps.setNotes(lapId, setupName: setupName?.trim(), note: note?.trim());

  Future<void> delete(int lapId) => _laps.delete(lapId);

  Future<void> export(int lapId, String path) => _laps.export(lapId, path.endsWith('.acclap') ? path : '$path.acclap');

  /// Imports a reference lap for [pair]. Throws when the track differs;
  /// returns a warning when the car differs.
  Future<({int lapId, String? warning})> import(String path, TrackCar pair) => _laps.import(path, pair);
}
