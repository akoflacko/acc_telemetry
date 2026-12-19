import 'package:acc_desktop/src/feature/engine/data/engine_mapper.dart';
import 'package:acc_desktop/src/feature/engine/domain/engine.dart';
import 'package:acc_desktop/src/rust/api/engine.dart' as rust;
import 'package:acc_shared/acc_shared.dart';
import 'package:flutter_test/flutter_test.dart';

import 'fakes.dart';

void main() {
  test('status: every bridge state and ACC status maps', () {
    expect(rust.BridgeStateDto.values.map((s) => EngineMapper.status(statusDto(state: s)).state).toSet(), {
      ...EngineState.values,
    });
    expect(rust.AccStatusDto.values.map((s) => EngineMapper.status(statusDto(acc: s)).accStatus).toSet(), {
      ...AccStatus.values,
    });
  });

  test('status fields', () {
    final s = EngineMapper.status(
      statusDto(
        state: rust.BridgeStateDto.live,
        acc: rust.AccStatusDto.live,
        mock: true,
        phones: 2,
        port: 9100,
        ips: ['192.168.1.20'],
        message: 'm',
        error: 'e',
      ),
    );
    expect(
      s,
      const EngineStatus(
        state: EngineState.live,
        accStatus: AccStatus.live,
        mock: true,
        phoneClients: 2,
        wsPort: 9100,
        localIps: ['192.168.1.20'],
        message: 'm',
        error: 'e',
      ),
    );
    expect(s.isRunning, isTrue);
    expect(EngineMapper.status(statusDto()).isRunning, isFalse);
  });

  test('live telemetry', () {
    final l = EngineMapper.live(liveDto(gear: -1));
    expect(l.gear, const Gear.reverse());
    expect(l.speedKmh, 187.5);
    expect(l.maxRpm, 7300);
    expect(l.currentLap, const Duration(milliseconds: 63412));
    expect(l.lastLap, const Duration(milliseconds: 108741));
    expect(l.bestLap, isNull, reason: '0 ms = no lap');
    expect(l.delta, const Duration(milliseconds: -431));
    expect((l.track, l.carModel, l.position, l.completedLaps), ('monza', 'amr_v8_vantage_gt3', 3, 12));
  });
}
