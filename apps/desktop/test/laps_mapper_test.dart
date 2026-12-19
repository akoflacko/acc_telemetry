import 'package:acc_desktop/src/feature/laps/data/laps_mapper.dart';
import 'package:acc_desktop/src/rust/api/laps.dart' as rust;
import 'package:acc_shared/acc_shared.dart';
import 'package:flutter_test/flutter_test.dart';

import 'fakes.dart';

void main() {
  test('lap', () {
    final l = LapsMapper.lap(lapDto(id: 5, lapNumber: 4, timeMs: 108500, isBest: true, setup: 'low df'));
    expect(
      (l.id, l.lapNumber, l.lapTime, l.isBest, l.setupName),
      (5, 4, const Duration(milliseconds: 108500), true, 'low df'),
    );
    expect(l.sectors, const [Duration(seconds: 36), Duration(seconds: 36), Duration(milliseconds: 36500)]);
    expect(l.flags.isClean, isTrue);
    expect(l.recordedAt.toUtc(), DateTime.utc(2026, 12, 19, 12));
    expect(LapsMapper.lap(lapDto(id: 1, timeMs: null)).lapTime, isNull);
  });

  test('analysis: channels per wheel, segments, tyres', () {
    final a = LapsMapper.analysis(analysisDto(lapDto(id: 3), lapDto(id: 2)));
    expect(a.lapChannels.pressure, hasLength(4));
    expect(a.lapChannels.pressure.every((w) => w.length == 201), isTrue);
    expect(a.segments.first.delta, const Duration(milliseconds: 400));
    expect(a.segments.first.lap.brakeStartPos, closeTo(0.08, 1e-6));
    expect(a.segments[1].contains(0.01), isTrue, reason: 'the straight crosses the finish line');
    expect(a.totalDelta, const Duration(milliseconds: 500));
    expect(a.tyres.map((t) => t.wheel), ['FL', 'FR', 'RL', 'RR']);
  });

  test('events', () {
    expect(
      LapsMapper.event(
        const rust.LapEventDto.lapSaved(lapId: 1, lapNumber: 2, lapTimeMs: 90000, clean: true, isBest: false),
      ),
      const LapEvent.lapSaved(lapId: 1, lapNumber: 2, lapTime: Duration(seconds: 90), clean: true, isBest: false),
    );
    expect(LapsMapper.event(const rust.LapEventDto.error(message: 'disk full')), const LapEvent.error('disk full'));
  });
}
