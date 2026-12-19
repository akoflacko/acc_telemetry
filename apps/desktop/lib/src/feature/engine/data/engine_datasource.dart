import 'package:acc_desktop/src/rust/api/engine.dart' as rust;

/// The Rust engine behind `flutter_rust_bridge`. The generated FRB types
/// do not leave the data layer of this feature: the repository maps them.
abstract interface class EngineDataSource {
  Future<void> start({required int wsPort, required bool mock, required int recordRateHz});
  Future<void> stop();

  /// Current status, then every change.
  Stream<rust.EngineStatusDto> status();

  /// Live values while the game (or mock) is live.
  Stream<rust.LiveTelemetryDto> live();
}

final class FrbEngineDataSource implements EngineDataSource {
  const FrbEngineDataSource();

  @override
  Future<void> start({required int wsPort, required bool mock, required int recordRateHz}) => rust.startEngine(
    settings: rust.EngineSettings(wsPort: wsPort, mock: mock, recordRateHz: recordRateHz),
  );

  @override
  Future<void> stop() => rust.stopEngine();

  @override
  Stream<rust.EngineStatusDto> status() => rust.engineStatusStream();

  @override
  Stream<rust.LiveTelemetryDto> live() => rust.liveTelemetryStream();
}
