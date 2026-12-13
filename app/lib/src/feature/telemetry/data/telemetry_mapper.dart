import 'package:acc_dashboard/src/feature/telemetry/domain/telemetry.dart';
import 'package:acc_dashboard/src/generated/telemetry.pb.dart' as pb;

/// protobuf -> domain. Used only by the telemetry repository.
abstract final class TelemetryMapper {
  /// `null` for an empty frame or an unknown payload from a newer bridge.
  static TelemetryEvent? event(pb.Frame frame) => switch (frame.whichPayload()) {
    pb.Frame_Payload.physics => TelemetryEvent.physics(physics(frame.physics)),
    pb.Frame_Payload.graphics => TelemetryEvent.graphics(graphics(frame.graphics)),
    pb.Frame_Payload.staticInfo => TelemetryEvent.session(session(frame.staticInfo)),
    pb.Frame_Payload.status => TelemetryEvent.bridge(bridge(frame.status)),
    pb.Frame_Payload.notSet => null,
  };

  static Wheels wheels(pb.Wheels w) =>
      Wheels(frontLeft: w.frontLeft, frontRight: w.frontRight, rearLeft: w.rearLeft, rearRight: w.rearRight);

  static PhysicsSample physics(pb.Physics p) => PhysicsSample(
    speedKmh: p.speedKmh,
    rpm: p.rpm,
    gear: Gear.fromNumber(p.gear),
    gas: p.gas,
    brake: p.brake,
    fuel: p.fuel,
    tyrePressure: wheels(p.tyrePressure),
    tyreCoreTemp: wheels(p.tyreCoreTemp),
    brakeTemp: wheels(p.brakeTemp),
    tcActive: p.tcActive > 0,
    absActive: p.absActive > 0,
  );

  static Duration? _lap(int ms) => ms > 0 ? Duration(milliseconds: ms) : null;

  static GraphicsSample graphics(pb.Graphics g) => GraphicsSample(
    status: accStatus(g.status),
    session: sessionType(g.session),
    currentLap: Duration(milliseconds: g.currentLapMs),
    lastLap: _lap(g.lastLapMs),
    bestLap: _lap(g.bestLapMs),
    delta: Duration(milliseconds: g.deltaLapMs),
    position: g.position,
    completedLaps: g.completedLaps,
    fuelPerLap: g.fuelPerLap,
    flag: flag(g.flag),
    tcLevel: g.tcLevel,
    absLevel: g.absLevel,
    trackPosition: g.normalizedCarPosition,
    sessionIndex: g.sessionIndex,
  );

  static SessionInfo session(pb.StaticInfo s) => SessionInfo(
    carModel: s.carModel,
    track: s.track,
    maxRpm: s.maxRpm,
    maxFuel: s.maxFuel,
    sharedMemoryVersion: s.smVersion,
  );

  static BridgeInfo bridge(pb.BridgeStatus s) => BridgeInfo(
    state: switch (s.state) {
      pb.BridgeState.BRIDGE_STATE_WAITING_FOR_GAME => BridgeState.waitingForGame,
      pb.BridgeState.BRIDGE_STATE_NOT_LIVE => BridgeState.notLive,
      pb.BridgeState.BRIDGE_STATE_LIVE => BridgeState.live,
      _ => BridgeState.unknown,
    },
    accStatus: accStatus(s.accStatus),
    mock: s.mock,
    protocolVersion: s.protocolVersion.value,
    bridgeVersion: s.bridgeVersion,
    message: s.message,
  );

  static AccStatus accStatus(pb.AccStatus s) => switch (s) {
    pb.AccStatus.ACC_STATUS_OFF => AccStatus.off,
    pb.AccStatus.ACC_STATUS_REPLAY => AccStatus.replay,
    pb.AccStatus.ACC_STATUS_LIVE => AccStatus.live,
    pb.AccStatus.ACC_STATUS_PAUSE => AccStatus.pause,
    _ => AccStatus.unknown,
  };

  static SessionType sessionType(pb.SessionType s) => switch (s) {
    pb.SessionType.SESSION_TYPE_PRACTICE => SessionType.practice,
    pb.SessionType.SESSION_TYPE_QUALIFY => SessionType.qualify,
    pb.SessionType.SESSION_TYPE_RACE => SessionType.race,
    pb.SessionType.SESSION_TYPE_HOTLAP => SessionType.hotlap,
    pb.SessionType.SESSION_TYPE_TIME_ATTACK => SessionType.timeAttack,
    pb.SessionType.SESSION_TYPE_DRIFT => SessionType.drift,
    pb.SessionType.SESSION_TYPE_DRAG => SessionType.drag,
    pb.SessionType.SESSION_TYPE_HOTSTINT => SessionType.hotstint,
    pb.SessionType.SESSION_TYPE_HOTSTINT_SUPERPOLE => SessionType.hotstintSuperpole,
    _ => SessionType.unknown,
  };

  static RaceFlag flag(pb.FlagType f) => switch (f) {
    pb.FlagType.FLAG_TYPE_BLUE => RaceFlag.blue,
    pb.FlagType.FLAG_TYPE_YELLOW => RaceFlag.yellow,
    pb.FlagType.FLAG_TYPE_BLACK => RaceFlag.black,
    pb.FlagType.FLAG_TYPE_WHITE => RaceFlag.white,
    pb.FlagType.FLAG_TYPE_CHECKERED => RaceFlag.checkered,
    pb.FlagType.FLAG_TYPE_PENALTY => RaceFlag.penalty,
    pb.FlagType.FLAG_TYPE_GREEN => RaceFlag.green,
    pb.FlagType.FLAG_TYPE_ORANGE => RaceFlag.orange,
    _ => RaceFlag.none,
  };
}
