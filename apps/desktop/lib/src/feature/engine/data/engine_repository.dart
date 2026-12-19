import 'package:acc_desktop/src/feature/engine/data/engine_datasource.dart';
import 'package:acc_desktop/src/feature/engine/data/engine_mapper.dart';
import 'package:acc_desktop/src/feature/engine/domain/engine.dart';

/// The telemetry engine in domain terms.
abstract interface class EngineRepository {
  Future<void> start(EngineSettings settings);
  Future<void> stop();
  Stream<EngineStatus> get status;
  Stream<LiveTelemetry> get live;
}

final class EngineRepositoryImpl implements EngineRepository {
  EngineRepositoryImpl(this._source);

  final EngineDataSource _source;

  @override
  Future<void> start(EngineSettings settings) =>
      _source.start(wsPort: settings.wsPort, mock: settings.mock, recordRateHz: settings.recordRateHz);

  @override
  Future<void> stop() => _source.stop();

  @override
  late final Stream<EngineStatus> status = _source.status().map(EngineMapper.status).asBroadcastStream();

  @override
  late final Stream<LiveTelemetry> live = _source.live().map(EngineMapper.live).asBroadcastStream();
}
