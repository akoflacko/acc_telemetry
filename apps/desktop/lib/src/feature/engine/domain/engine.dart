import 'package:acc_shared/acc_shared.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'engine.freezed.dart';

/// What the telemetry engine is doing.
enum EngineState {
  /// Not running (never started, stopped, or failed to start).
  stopped,

  /// Started, no report from the bridge yet.
  starting,

  /// ACC is not running.
  waitingForGame,

  /// ACC runs but the car is not on track (menu, replay, pause).
  notLive,

  /// Telemetry is flowing.
  live,
}

/// Engine and phone-server status.
@freezed
abstract class EngineStatus with _$EngineStatus {
  const factory EngineStatus({
    @Default(EngineState.stopped) EngineState state,
    @Default(AccStatus.unknown) AccStatus accStatus,
    @Default(false) bool mock,
    @Default(0) int phoneClients,

    /// 0 while stopped.
    @Default(0) int wsPort,
    @Default(<String>[]) List<String> localIps,
    @Default('') String message,

    /// Why the engine could not start.
    String? error,
  }) = _EngineStatus;

  const EngineStatus._();

  bool get isRunning => state != EngineState.stopped;
}

/// Persisted engine settings.
@freezed
abstract class EngineSettings with _$EngineSettings {
  const factory EngineSettings({
    @Default(9100) int wsPort,
    @Default(false) bool mock,

    /// Polling and lap recording rate, Hz.
    @Default(100) int recordRateHz,
  }) = _EngineSettings;

  const EngineSettings._();

  /// Error message, or null when valid.
  static String? validatePort(int port) => port < 1 || port > 65535 ? 'Порт 1–65535' : null;

  static String? validateRate(int hz) => hz < 10 || hz > 500 ? 'Частота 10–500 Гц' : null;
}

/// Latest live values (30 Hz).
@freezed
abstract class LiveTelemetry with _$LiveTelemetry {
  const factory LiveTelemetry({
    /// km/h
    @Default(0) double speedKmh,
    @Default(0) int rpm,
    @Default(Gear.neutral()) Gear gear,

    /// 0..1
    @Default(0) double gas,

    /// 0..1
    @Default(0) double brake,

    /// litres
    @Default(0) double fuel,

    /// 0 = unknown
    @Default(0) int maxRpm,
    @Default('') String track,
    @Default('') String carModel,
    @Default(Duration.zero) Duration currentLap,
    Duration? lastLap,
    Duration? bestLap,
    @Default(Duration.zero) Duration delta,
    @Default(0) int position,
    @Default(0) int completedLaps,

    /// World position, m; null until the game reports it.
    double? x,
    double? z,

    /// Direction of the nose, rad, clockwise from east on a north-up map.
    double? heading,
    @Default(CarShape()) CarShape shape,

    /// Lap time at this frame ([currentLap] comes less often).
    @Default(Duration.zero) Duration lapClock,
  }) = _LiveTelemetry;
}
