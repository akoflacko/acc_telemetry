import 'dart:typed_data';

import 'package:flutter/material.dart';

/// A coloured part of the track on a [TrackMap].
@immutable
class MapSegment {
  const MapSegment({required this.start, required this.end, required this.color});

  /// 0..1 along the lap; `start > end` crosses the finish line.
  final double start;
  final double end;
  final Color color;

  bool contains(double p) => start <= end ? p >= start && p < end : p >= start || p < end;
}

/// The track seen from above, from the X/Z path of a lap (evenly spaced
/// along the lap). Segments are coloured; a tap selects the segment under it.
class TrackMap extends StatelessWidget {
  const TrackMap({
    required this.x,
    required this.z,
    this.segments = const [],
    this.selected,
    this.onSegmentTap,
    this.cursor,
    this.baseColor = const Color(0xFF5A6675),
    super.key,
  });

  final Float32List x;
  final Float32List z;
  final List<MapSegment> segments;
  final int? selected;
  final ValueChanged<int?>? onSegmentTap;

  /// A marker at this position, 0..1.
  final double? cursor;
  final Color baseColor;

  /// Index of the point nearest to [local] in a map of [size], or null.
  static int? nearestPoint(Float32List x, Float32List z, Size size, Offset local, {double maxDistance = 24}) {
    final t = _Transform.fit(x, z, size);
    if (t == null) return null;
    var best = -1;
    var bestD = double.infinity;
    for (var i = 0; i < x.length; i++) {
      final d = (t.apply(x[i], z[i]) - local).distanceSquared;
      if (d < bestD) {
        bestD = d;
        best = i;
      }
    }
    return bestD <= maxDistance * maxDistance ? best : null;
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, c) => GestureDetector(
      onTapUp: onSegmentTap == null
          ? null
          : (d) {
              final i = nearestPoint(x, z, c.biggest, d.localPosition);
              if (i == null) return onSegmentTap!(null);
              final pos = x.length < 2 ? 0.0 : i / (x.length - 1);
              final s = segments.indexWhere((s) => s.contains(pos));
              onSegmentTap!(s < 0 ? null : s);
            },
      child: CustomPaint(
        size: Size.infinite,
        painter: _MapPainter(x: x, z: z, segments: segments, selected: selected, cursor: cursor, baseColor: baseColor),
      ),
    ),
  );
}

class _Transform {
  _Transform(this.scale, this.dx, this.dy, this.minX, this.minZ);

  final double scale;
  final double dx;
  final double dy;
  final double minX;
  final double minZ;

  /// Fits the path into [size] with a margin, keeping proportions. North (−Z
  /// in ACC's world) is up, so a right turn turns right on the map.
  static _Transform? fit(Float32List x, Float32List z, Size size, {double margin = 16}) {
    if (x.length < 2 || size.isEmpty) return null;
    var minX = double.infinity, maxX = double.negativeInfinity, minZ = double.infinity, maxZ = double.negativeInfinity;
    for (var i = 0; i < x.length; i++) {
      minX = x[i] < minX ? x[i] : minX;
      maxX = x[i] > maxX ? x[i] : maxX;
      minZ = z[i] < minZ ? z[i] : minZ;
      maxZ = z[i] > maxZ ? z[i] : maxZ;
    }
    final w = (maxX - minX).clamp(1e-3, double.infinity);
    final h = (maxZ - minZ).clamp(1e-3, double.infinity);
    final scale = [(size.width - 2 * margin) / w, (size.height - 2 * margin) / h].reduce((a, b) => a < b ? a : b);
    final dx = (size.width - w * scale) / 2;
    final dy = (size.height - h * scale) / 2;
    return _Transform(scale, dx, dy, minX, minZ);
  }

  Offset apply(double x, double z) => Offset(dx + (x - minX) * scale, dy + (z - minZ) * scale);
}

class _MapPainter extends CustomPainter {
  _MapPainter({
    required this.x,
    required this.z,
    required this.segments,
    required this.selected,
    required this.cursor,
    required this.baseColor,
  });

  final Float32List x;
  final Float32List z;
  final List<MapSegment> segments;
  final int? selected;
  final double? cursor;
  final Color baseColor;

  @override
  void paint(Canvas canvas, Size size) {
    final t = _Transform.fit(x, z, size);
    if (t == null) return;
    final n = x.length;
    double pos(int i) => i / (n - 1);
    Path pathWhere(bool Function(double p) test) {
      final p = Path();
      var drawing = false;
      for (var i = 0; i < n; i++) {
        if (test(pos(i))) {
          final o = t.apply(x[i], z[i]);
          drawing ? p.lineTo(o.dx, o.dy) : p.moveTo(o.dx, o.dy);
          drawing = true;
        } else {
          drawing = false;
        }
      }
      return p;
    }

    final base = Paint()
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    canvas.drawPath(
      pathWhere((_) => true),
      base
        ..color = baseColor
        ..strokeWidth = 5,
    );
    for (var i = 0; i < segments.length; i++) {
      final s = segments[i];
      canvas.drawPath(
        pathWhere(s.contains),
        base
          ..color = s.color
          ..strokeWidth = i == selected ? 9 : 5,
      );
    }
    // Start / finish line.
    final start = t.apply(x[0], z[0]);
    canvas.drawCircle(start, 5, Paint()..color = Colors.white);
    if (cursor case final c?) {
      final i = (c * (n - 1)).round().clamp(0, n - 1);
      canvas.drawCircle(t.apply(x[i], z[i]), 6, Paint()..color = const Color(0xFF4F9DFF));
    }
  }

  @override
  bool shouldRepaint(_MapPainter old) =>
      !identical(old.x, x) || old.selected != selected || old.cursor != cursor || !identical(old.segments, segments);
}
