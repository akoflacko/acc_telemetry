import 'package:acc_desktop/src/feature/engine/domain/engine.dart';
import 'package:acc_desktop/src/rust/api/engine.dart' as rust;
import 'package:acc_shared/acc_shared.dart';

/// FRB DTOs -> domain. Used only by the engine repository.
abstract final class EngineMapper {
  static EngineStatus status(rust.EngineStatusDto s) => EngineStatus(
    state: switch (s.state) {
      rust.BridgeStateDto.stopped => EngineState.stopped,
      rust.BridgeStateDto.starting => EngineState.starting,
      rust.BridgeStateDto.waitingForGame => EngineState.waitingForGame,
      rust.BridgeStateDto.notLive => EngineState.notLive,
      rust.BridgeStateDto.live => EngineState.live,
    },
    accStatus: switch (s.accStatus) {
      rust.AccStatusDto.unknown => AccStatus.unknown,
      rust.AccStatusDto.off => AccStatus.off,
      rust.AccStatusDto.replay => AccStatus.replay,
      rust.AccStatusDto.live => AccStatus.live,
      rust.AccStatusDto.pause => AccStatus.pause,
    },
    mock: s.mock,
    phoneClients: s.phoneClients,
    wsPort: s.wsPort,
    localIps: List.unmodifiable(s.localIps),
    message: s.message,
    error: s.error,
  );

  static Duration? _lap(int ms) => ms > 0 ? Duration(milliseconds: ms) : null;

  static LiveTelemetry live(rust.LiveTelemetryDto l) => LiveTelemetry(
    speedKmh: l.speedKmh,
    rpm: l.rpm,
    gear: Gear.fromNumber(l.gear),
    gas: l.gas,
    brake: l.brake,
    fuel: l.fuel,
    maxRpm: l.maxRpm,
    track: l.track,
    carModel: l.carModel,
    currentLap: Duration(milliseconds: l.currentLapMs),
    lastLap: _lap(l.lastLapMs),
    bestLap: _lap(l.bestLapMs),
    delta: Duration(milliseconds: l.deltaMs),
    position: l.position,
    completedLaps: l.completedLaps,
    x: l.x,
    z: l.z,
    heading: l.heading,
    shape: CarShape(frontAxle: l.shape.frontAxleM, rearAxle: l.shape.rearAxleM, trackWidth: l.shape.trackWidthM),
    lapClock: Duration(microseconds: (l.lapClockMs * 1000).round()),
  );
}
