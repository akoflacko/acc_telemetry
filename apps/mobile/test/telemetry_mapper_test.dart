import 'dart:io';

import 'package:acc_dashboard/src/feature/telemetry/data/telemetry_mapper.dart';
import 'package:acc_dashboard/src/feature/telemetry/domain/telemetry.dart';
import 'package:acc_dashboard/src/generated/telemetry.pb.dart' as pb;
import 'package:acc_dashboard/src/generated/telemetry.pbenum.dart' as pbe;
import 'package:flutter_test/flutter_test.dart';

TelemetryEvent? fixture(String name) =>
    TelemetryMapper.event(pb.Frame.fromBuffer(File('../../fixtures/$name.bin').readAsBytesSync()));

void main() {
  test('physics', () {
    final event = fixture('physics_live');
    expect(event, isA<PhysicsEvent>());
    final p = (event! as PhysicsEvent).sample;
    expect(p.speedKmh, 187.5);
    expect(p.rpm, 7840);
    expect(p.gear, const Gear.forward(4));
    expect(p.gear.label, '4');
    expect(p.gas, 1.0);
    expect(p.brake, 0.0);
    expect(p.fuel, 42.25);
    expect(p.tyrePressure, const Wheels(frontLeft: 26.5, frontRight: 26.75, rearLeft: 26.25, rearRight: 27.5));
    expect(p.tyreCoreTemp.values, [84.5, 86.0, 81.25, 82.0]);
    expect(p.brakeTemp.values, [412.0, 405.5, 298.0, 301.25]);
    expect(p.tcActive, isTrue);
    expect(p.absActive, isFalse);
  });

  test('gears', () {
    expect((fixture('physics_reverse')! as PhysicsEvent).sample.gear, const Gear.reverse());
    expect((fixture('physics_neutral')! as PhysicsEvent).sample.gear, const Gear.neutral());
    expect(Gear.fromNumber(-1).label, 'R');
    expect(Gear.fromNumber(0).label, 'N');
    expect(Gear.fromNumber(1).label, '1');
  });

  test('missing wheel data maps to zeros', () {
    final p = (fixture('physics_neutral')! as PhysicsEvent).sample;
    expect(p.tyrePressure, Wheels.zero);
  });

  test('graphics', () {
    final g = (fixture('graphics_race')! as GraphicsEvent).sample;
    expect(g.status, AccStatus.live);
    expect(g.session, SessionType.race);
    expect(g.currentLap, const Duration(milliseconds: 63412));
    expect(g.lastLap, const Duration(milliseconds: 108741));
    expect(g.bestLap, const Duration(milliseconds: 107986));
    expect(g.delta, const Duration(milliseconds: -1250));
    expect(g.position, 3);
    expect(g.completedLaps, 12);
    expect(g.fuelPerLap, 2.875);
    expect(g.flag, RaceFlag.yellow);
    expect(g.tcLevel, 3);
    expect(g.absLevel, 2);
    expect(g.trackPosition, 0.5625);
    expect(g.sessionIndex, 2);
  });

  test('graphics without laps and other enums', () {
    final g = (fixture('graphics_slower')! as GraphicsEvent).sample;
    expect(g.status, AccStatus.pause);
    expect(g.session, SessionType.hotstintSuperpole);
    expect(g.flag, RaceFlag.orange);
    expect(g.lastLap, isNull);
    expect(g.bestLap, isNull);
    expect(g.delta, const Duration(milliseconds: 2048));
  });

  test('session and bridge', () {
    expect(
      (fixture('static_info')! as SessionEvent).info,
      const SessionInfo(
        carModel: 'porsche_992_gt3_r',
        track: 'nürburgring',
        maxRpm: 9250,
        maxFuel: 120,
        sharedMemoryVersion: '1.9',
      ),
    );
    final waiting = (fixture('status_waiting')! as BridgeEvent).info;
    expect(waiting.state, BridgeState.waitingForGame);
    expect(waiting.accStatus, AccStatus.unknown);
    expect(waiting.message, contains('acpmf_physics'));
    final live = (fixture('status_live_mock')! as BridgeEvent).info;
    expect((live.state, live.accStatus, live.mock, live.protocolVersion), (BridgeState.live, AccStatus.live, true, 1));
  });

  test('empty frame maps to nothing', () => expect(fixture('empty_frame'), isNull));

  test('every protocol enum value has a domain value', () {
    for (final v in pbe.FlagType.values) {
      expect(TelemetryMapper.flag(v), isA<RaceFlag>());
    }
    expect(pbe.FlagType.values.map(TelemetryMapper.flag).toSet().length, RaceFlag.values.length);
    expect(pbe.SessionType.values.map(TelemetryMapper.sessionType).toSet().length, SessionType.values.length);
    expect(pbe.AccStatus.values.map(TelemetryMapper.accStatus).toSet().length, AccStatus.values.length);
  });
}
