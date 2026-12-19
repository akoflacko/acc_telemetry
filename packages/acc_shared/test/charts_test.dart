import 'dart:math' as math;
import 'dart:typed_data';

import 'package:acc_shared/acc_shared.dart';
import 'package:acc_shared/src/charts/decimate.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('decimation keeps peaks and bounds the path size', () {
    final values = Float32List(20000);
    values[12345] = 100; // a single spike
    final path = decimatedPath(values, const Rect.fromLTWH(0, 0, 400, 100), 0, 100);
    final bounds = path.getBounds();
    expect(bounds.top, closeTo(0, 0.5), reason: 'the spike reaches the top');
    expect(bounds.bottom, closeTo(100, 0.5));
    final metrics = path.computeMetrics().toList();
    expect(metrics, hasLength(1));
  });

  test('range and formatting', () {
    expect(
      range([
        Float32List.fromList([3, -2, 5]),
      ]),
      (-2.0, 5.0),
    );
    expect(formatLapTime(const Duration(milliseconds: 107986)), '1:47.986');
    expect(formatLapTime(null), '--:--.---');
    expect(formatDeltaTime(const Duration(milliseconds: -431)), '-0.431');
    expect(formatDeltaTime(const Duration(milliseconds: 1250)), '+1.250');
  });

  test('segments containing positions across the line', () {
    const s = MapSegment(start: 0.9, end: 0.1, color: Colors.red);
    expect(s.contains(0.95), isTrue);
    expect(s.contains(0.05), isTrue);
    expect(s.contains(0.5), isFalse);
    const flags = LapFlags(outLap: true);
    expect(flags.isClean, isFalse);
    expect(const LapFlags().isClean, isTrue);
  });

  testWidgets('charts and map render 2000+ points and map taps select segments', (tester) async {
    const n = 2001;
    final x = Float32List.fromList([for (var i = 0; i < n; i++) 300 * _cos(i / (n - 1))]);
    final z = Float32List.fromList([for (var i = 0; i < n; i++) 200 * _sin(i / (n - 1))]);
    final speed = Float32List.fromList([for (var i = 0; i < n; i++) 150 + 100 * _sin(i / 100)]);
    int? tapped;
    await tester.binding.setSurfaceSize(const Size(800, 900));
    await tester.pumpWidget(
      MaterialApp(
        home: Column(
          children: [
            SizedBox(
              height: 200,
              child: LineChart(
                series: [ChartSeries(values: speed, color: Colors.red, label: 'lap')],
                title: 'Speed',
                highlight: (0.2, 0.3),
                cursor: 0.5,
              ),
            ),
            SizedBox(
              height: 150,
              child: DeltaChart(deltaMs: speed, highlight: (0.9, 0.1)),
            ),
            SizedBox(
              height: 400,
              child: TrackMap(
                x: x,
                z: z,
                segments: const [
                  MapSegment(start: 0, end: 0.5, color: Colors.green),
                  MapSegment(start: 0.5, end: 1, color: Colors.red),
                ],
                onSegmentTap: (s) => tapped = s,
              ),
            ),
          ],
        ),
      ),
    );
    expect(tester.takeException(), isNull);
    // The point at 3/4 of the lap (cos = 0, sin = -1) is at the bottom centre of the map (north up).
    final map = tester.getRect(find.byType(TrackMap));
    await tester.tapAt(Offset(map.center.dx, map.bottom - 16));
    expect(tapped, 1);
    await tester.tapAt(Offset(map.center.dx, map.top + 16));
    expect(tapped, 0);
  });
}

double _cos(double t) => math.cos(t * 2 * math.pi);
double _sin(double t) => math.sin(t * 2 * math.pi);
