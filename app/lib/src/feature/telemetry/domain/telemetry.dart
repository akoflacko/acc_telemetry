import 'package:freezed_annotation/freezed_annotation.dart';

part 'telemetry.freezed.dart';

/// ACC session status.
enum AccStatus { unknown, off, replay, live, pause }

/// ACC session type.
enum SessionType { unknown, practice, qualify, race, hotlap, timeAttack, drift, drag, hotstint, hotstintSuperpole }

/// Flag shown to the player.
enum RaceFlag { none, blue, yellow, black, white, checkered, penalty, green, orange }

/// What the bridge on the PC is doing.
enum BridgeState { unknown, waitingForGame, notLive, live }

/// One value per wheel.
@freezed
abstract class Wheels with _$Wheels {
  const factory Wheels({
    @Default(0) double frontLeft,
    @Default(0) double frontRight,
    @Default(0) double rearLeft,
    @Default(0) double rearRight,
  }) = _Wheels;

  const Wheels._();

  static const zero = Wheels();

  /// FL, FR, RL, RR.
  List<double> get values => [frontLeft, frontRight, rearLeft, rearRight];
}

/// Selected gear.
@freezed
sealed class Gear with _$Gear {
  const factory Gear.reverse() = GearReverse;
  const factory Gear.neutral() = GearNeutral;
  const factory Gear.forward(int number) = GearForward;

  const Gear._();

  /// From the protocol numbering: -1 = R, 0 = N, 1.. = gear.
  factory Gear.fromNumber(int n) => switch (n) {
    < 0 => const Gear.reverse(),
    0 => const Gear.neutral(),
    _ => Gear.forward(n),
  };

  String get label => switch (this) {
    GearReverse() => 'R',
    GearNeutral() => 'N',
    GearForward(:final number) => '$number',
  };
}

/// Fast-changing car data (30 Hz).
@freezed
abstract class PhysicsSample with _$PhysicsSample {
  const factory PhysicsSample({
    /// km/h
    @Default(0) double speedKmh,

    /// rpm
    @Default(0) int rpm,
    @Default(Gear.neutral()) Gear gear,

    /// 0..1
    @Default(0) double gas,

    /// 0..1
    @Default(0) double brake,

    /// litres
    @Default(0) double fuel,

    /// psi
    @Default(Wheels.zero) Wheels tyrePressure,

    /// °C
    @Default(Wheels.zero) Wheels tyreCoreTemp,

    /// °C
    @Default(Wheels.zero) Wheels brakeTemp,

    /// traction control intervening right now
    @Default(false) bool tcActive,

    /// ABS intervening right now
    @Default(false) bool absActive,
  }) = _PhysicsSample;
}

/// Session and timing data (10 Hz).
@freezed
abstract class GraphicsSample with _$GraphicsSample {
  const factory GraphicsSample({
    @Default(AccStatus.unknown) AccStatus status,
    @Default(SessionType.unknown) SessionType session,
    @Default(Duration.zero) Duration currentLap,

    /// null until a lap was completed
    Duration? lastLap,

    /// null until a lap was completed
    Duration? bestLap,

    /// negative = faster than the best lap
    @Default(Duration.zero) Duration delta,
    @Default(0) int position,
    @Default(0) int completedLaps,

    /// litres per lap; 0 = unknown yet
    @Default(0) double fuelPerLap,
    @Default(RaceFlag.none) RaceFlag flag,
    @Default(0) int tcLevel,
    @Default(0) int absLevel,

    /// 0..1 along the lap
    @Default(0) double trackPosition,
    @Default(0) int sessionIndex,
  }) = _GraphicsSample;
}

/// Car and track of the current session.
@freezed
abstract class SessionInfo with _$SessionInfo {
  const factory SessionInfo({
    @Default('') String carModel,
    @Default('') String track,

    /// rpm
    @Default(0) int maxRpm,

    /// litres
    @Default(0) double maxFuel,
    @Default('') String sharedMemoryVersion,
  }) = _SessionInfo;
}

/// State reported by the bridge.
@freezed
abstract class BridgeInfo with _$BridgeInfo {
  const factory BridgeInfo({
    @Default(BridgeState.unknown) BridgeState state,
    @Default(AccStatus.unknown) AccStatus accStatus,
    @Default(false) bool mock,
    @Default(0) int protocolVersion,
    @Default('') String bridgeVersion,
    @Default('') String message,
  }) = _BridgeInfo;
}

/// One message from the bridge, in domain terms.
@freezed
sealed class TelemetryEvent with _$TelemetryEvent {
  const factory TelemetryEvent.physics(PhysicsSample sample) = PhysicsEvent;
  const factory TelemetryEvent.graphics(GraphicsSample sample) = GraphicsEvent;
  const factory TelemetryEvent.session(SessionInfo info) = SessionEvent;
  const factory TelemetryEvent.bridge(BridgeInfo info) = BridgeEvent;
}

/// State of the link to the bridge (the WebSocket connection).
@freezed
sealed class LinkState with _$LinkState {
  /// Not connected and not trying to.
  const factory LinkState.idle({String? reason}) = LinkIdle;

  /// Opening a connection.
  const factory LinkState.connecting({required int attempt}) = LinkConnecting;

  /// Connected.
  const factory LinkState.connected() = LinkConnected;

  /// Lost; the next attempt starts after [delay].
  const factory LinkState.reconnecting({required int attempt, required Duration delay, required String reason}) =
      LinkReconnecting;

  /// Paused while the app is in the background.
  const factory LinkState.suspended() = LinkSuspended;

  const LinkState._();

  bool get isConnected => this is LinkConnected;
}
