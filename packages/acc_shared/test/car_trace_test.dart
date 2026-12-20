import 'dart:math' as math;
import 'dart:typed_data';

import 'package:acc_shared/acc_shared.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Float32List _f(double Function(double p) f, [int n = 1001]) =>
    Float32List.fromList([for (var i = 0; i < n; i++) f(i / (n - 1))]);

/// A straight to the east, 1 km in 100 s, the nose 0.1 rad to the right.
CarTrace _east({bool measured = true}) => CarTrace(
  time: _f((p) => p * 100000),
  x: _f((p) => p * 1000),
  z: _f((p) => 20),
  heading: _f((p) => 0.1),
  headingMeasured: measured,
);

void main() {
  test('a pose has the position, the nose and the slide', () {
    final pose = _east().poseAt(0.2505)!;
    expect(pose.x, closeTo(250.5, 0.01));
    expect(pose.z, 20);
    expect(pose.travel, closeTo(0, 1e-6));
    expect(pose.slide, closeTo(0.1, 1e-6), reason: 'nose right of the travel');
    final old = _east(measured: false).poseAt(0.25)!;
    expect((old.slide, old.headingMeasured), (0, false), reason: 'an old lap has no recorded nose');
  });

  test('a tight corner without a slide shows none', () {
    // The rear axle runs on a circle of 15 m, the car position is 1.35 m ahead of it.
    const r = 15.0, rear = 1.35;
    double turn(double p) => p * 4;
    final t = CarTrace(
      time: _f((p) => p * 10000),
      x: _f((p) => r * math.cos(turn(p)) - rear * math.sin(turn(p))),
      z: _f((p) => r * math.sin(turn(p)) + rear * math.cos(turn(p))),
      heading: _f((p) => turn(p) + math.pi / 2),
      headingMeasured: true,
    );
    final pose = t.poseAt(0.5)!;
    expect(pose.slide, closeTo(0, 0.002));
    expect(wrapAngle(pose.heading - pose.travel).abs(), greaterThan(0.08), reason: 'the middle of the car moves askew');
  });

  test('time and position convert both ways', () {
    final t = _east();
    expect(t.posAt(t.timeAt(0.333)), closeTo(0.333, 1e-5));
    expect(t.posAt(0), 0);
    expect(t.posAt(100001), isNull, reason: 'the lap is over');
  });

  test('angles wrap', () {
    expect(wrapAngle(2 * math.pi + 0.5), closeTo(0.5, 1e-9));
    expect(wrapAngle(-1.5 * math.pi), closeTo(math.pi / 2, 1e-9));
  });

  testWidgets('the close-up draws cars, lines and edges at any place', (tester) async {
    final t = _east();
    for (final pos in [0.0, 0.5, 1.0]) {
      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: CloseUpMap(
            cars: [CloseUpCar(pose: t.poseAt(pos)!, color: Colors.red)],
            lines: [CloseUpLine(x: t.x, z: t.z, color: Colors.red)],
            edges: TrackEdges(leftX: t.x, leftZ: _f((p) => 14), rightX: t.x, rightZ: _f((p) => 26)),
          ),
        ),
      );
      expect(tester.takeException(), isNull);
    }
  });
}
