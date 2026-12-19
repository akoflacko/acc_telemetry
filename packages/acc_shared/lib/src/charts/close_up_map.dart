import 'dart:math' as math;
import 'dart:typed_data';

import 'package:acc_shared/src/car_trace.dart';
import 'package:flutter/material.dart';

/// A driven line on a [CloseUpMap].
@immutable
class CloseUpLine {
  const CloseUpLine({required this.x, required this.z, required this.color});

  final Float32List x;
  final Float32List z;
  final Color color;
}

/// A car on a [CloseUpMap].
@immutable
class CloseUpCar {
  const CloseUpCar({required this.pose, required this.color});

  final CarPose pose;
  final Color color;
}

/// The track around the first car, seen from above at its real scale. The car
/// travels upwards, so a slide shows as the car standing askew.
class CloseUpMap extends StatelessWidget {
  const CloseUpMap({required this.cars, this.edges, this.lines = const [], this.metres = 60, super.key});

  /// The first one is followed; the others are drawn below it.
  final List<CloseUpCar> cars;
  final TrackEdges? edges;
  final List<CloseUpLine> lines;

  /// How much of the track fits the height.
  final double metres;

  @override
  Widget build(BuildContext context) => ClipRect(
    child: CustomPaint(
      size: Size.infinite,
      painter: _CloseUpPainter(cars: cars, edges: edges, lines: lines, metres: metres),
    ),
  );
}

class _CloseUpPainter extends CustomPainter {
  _CloseUpPainter({required this.cars, required this.edges, required this.lines, required this.metres});

  final List<CloseUpCar> cars;
  final TrackEdges? edges;
  final List<CloseUpLine> lines;
  final double metres;

  /// Share of the height below the car: more road ahead than behind.
  static const _carAt = 0.68;

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawRect(Offset.zero & size, Paint()..color = const Color(0xFF12161B));
    if (cars.isEmpty || size.isEmpty) return;
    final me = cars.first.pose;
    final scale = size.height / metres;
    canvas
      ..save()
      ..translate(size.width / 2, size.height * _carAt)
      ..scale(scale)
      ..rotate(-me.travel - math.pi / 2);
    // World offsets from the car from here on: Float32 canvas coordinates stay precise.
    final reach = math.sqrt(size.width * size.width + size.height * size.height) / scale;
    if (edges case final e?) _edges(canvas, e, me, reach);
    for (final l in lines) {
      _polyline(canvas, l.x, l.z, me, reach, _stroke(l.color, 0.2), closed: false);
    }
    for (final car in cars.reversed) {
      _car(canvas, car, me);
    }
    canvas.restore();
  }

  static Paint _stroke(Color color, double width) => Paint()
    ..style = PaintingStyle.stroke
    ..strokeWidth = width
    ..strokeJoin = StrokeJoin.round
    ..color = color;

  void _edges(Canvas canvas, TrackEdges e, CarPose me, double reach) {
    final n = e.leftX.length;
    final asphalt = Path();
    bool near(int i) => (e.leftX[i] - me.x).abs() < reach + 20 && (e.leftZ[i] - me.z).abs() < reach + 20;
    for (var i = 0; i < n; i++) {
      final j = (i + 1) % n;
      if (!near(i) && !near(j)) continue;
      asphalt
        ..moveTo(e.leftX[i] - me.x, e.leftZ[i] - me.z)
        ..lineTo(e.leftX[j] - me.x, e.leftZ[j] - me.z)
        ..lineTo(e.rightX[j] - me.x, e.rightZ[j] - me.z)
        ..lineTo(e.rightX[i] - me.x, e.rightZ[i] - me.z)
        ..close();
    }
    const grey = Color(0xFF313942);
    canvas
      ..drawPath(asphalt, Paint()..color = grey)
      ..drawPath(asphalt, _stroke(grey, 0.1)); // hides the seams between the pieces
    final white = _stroke(const Color(0xFFE9EDF2), 0.25);
    _polyline(canvas, e.leftX, e.leftZ, me, reach, white, closed: true);
    _polyline(canvas, e.rightX, e.rightZ, me, reach, white, closed: true);
  }

  void _polyline(
    Canvas canvas,
    Float32List x,
    Float32List z,
    CarPose me,
    double reach,
    Paint paint, {
    required bool closed,
  }) {
    final path = Path();
    var drawing = false;
    final n = x.length;
    for (var k = 0; k < (closed ? n + 1 : n); k++) {
      final i = k % n;
      final dx = x[i] - me.x, dz = z[i] - me.z;
      if (dx.abs() > reach + 20 || dz.abs() > reach + 20) {
        drawing = false;
        continue;
      }
      drawing ? path.lineTo(dx, dz) : path.moveTo(dx, dz);
      drawing = true;
    }
    canvas.drawPath(path, paint);
  }

  void _car(Canvas canvas, CloseUpCar car, CarPose me) {
    final p = car.pose;
    final s = p.shape;
    final half = s.trackWidth / 2;
    canvas
      ..save()
      ..translate(p.x - me.x, p.z - me.z)
      ..rotate(p.heading);
    final tyre = Paint()..color = const Color(0xFF05070A);
    for (final along in [s.frontAxle, -s.rearAxle]) {
      for (final side in [-half, half]) {
        canvas.drawRect(Rect.fromCenter(center: Offset(along, side), width: 0.68, height: 0.32), tyre);
      }
    }
    final body = RRect.fromLTRBR(
      -s.rearAxle - 0.95,
      -half - 0.1,
      s.frontAxle + 0.95,
      half + 0.1,
      const Radius.circular(0.45),
    );
    canvas
      ..drawRRect(body, Paint()..color = car.color.withValues(alpha: car.color.a * 0.75))
      ..drawRRect(body, _stroke(car.color, 0.12));
    // The windscreen shows which end is the nose.
    final glass = Path()
      ..moveTo(s.frontAxle - 0.35, -half + 0.2)
      ..lineTo(s.frontAxle - 0.35, half - 0.2)
      ..lineTo(s.frontAxle - 1.15, half - 0.35)
      ..lineTo(s.frontAxle - 1.15, -half + 0.35)
      ..close();
    canvas
      ..drawPath(glass, Paint()..color = const Color(0xE60B0E12))
      ..restore();
  }

  @override
  bool shouldRepaint(_CloseUpPainter old) => true; // rebuilt only when the car moved
}
