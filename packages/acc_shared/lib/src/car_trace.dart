import 'dart:math' as math;
import 'dart:typed_data';

import 'package:freezed_annotation/freezed_annotation.dart';

part 'car_trace.freezed.dart';

/// Axles of a car relative to its position, m. The body is drawn a little
/// larger: the game does not report it.
@freezed
abstract class CarShape with _$CarShape {
  const factory CarShape({
    @Default(1.4) double frontAxle,
    @Default(1.35) double rearAxle,
    @Default(1.7) double trackWidth,
  }) = _CarShape;
}

/// Where a car is and where its nose points. World coordinates in metres: x
/// east, z south; angles in radians, clockwise from east on a north-up map.
@freezed
abstract class CarPose with _$CarPose {
  const factory CarPose({
    required double x,
    required double z,

    /// Direction of the nose.
    required double heading,

    /// Direction of travel.
    required double travel,

    /// Slide of the rear axle, rad, see [rearSlide].
    @Default(0) double slide,

    /// False: the nose was not recorded, [heading] equals [travel].
    @Default(true) bool headingMeasured,
    @Default(CarShape()) CarShape shape,
  }) = _CarPose;
}

/// How far the rear axle slides sideways between two moments: the angle between
/// the nose and the way the rear axle went, rad. Positive: the tail hangs out to
/// the left. The rear axle, not the middle of the car: in a tight corner the
/// middle moves askew even without any slide.
double rearSlide({
  required (double x, double z, double heading) from,
  required (double x, double z, double heading) to,
  required double rearAxle,
}) {
  final (x0, z0, h0) = from;
  final (x1, z1, h1) = to;
  final dx = (x1 - rearAxle * math.cos(h1)) - (x0 - rearAxle * math.cos(h0));
  final dz = (z1 - rearAxle * math.sin(h1)) - (z0 - rearAxle * math.sin(h0));
  final heading = h0 + wrapAngle(h1 - h0) / 2;
  return wrapAngle(heading - math.atan2(dz, dx));
}

/// [a] within −π..π.
double wrapAngle(double a) => a - 2 * math.pi * ((a + math.pi) / (2 * math.pi)).floorToDouble();

/// A car over one lap: evenly spaced by distance, like the analysis channels.
@freezed
abstract class CarTrace with _$CarTrace {
  const factory CarTrace({
    /// Lap time at each point, ms.
    required Float32List time,
    required Float32List x,
    required Float32List z,
    required Float32List heading,
    required bool headingMeasured,
    @Default(CarShape()) CarShape shape,
  }) = _CarTrace;

  const CarTrace._();

  int get _last => x.length - 1;

  static double _lerp(Float32List v, double i) {
    final a = i.floor().clamp(0, v.length - 1);
    final b = (a + 1).clamp(0, v.length - 1);
    return v[a] + (v[b] - v[a]) * (i - a);
  }

  /// Lap time at [pos] (0..1), ms.
  double timeAt(double pos) => _lerp(time, pos.clamp(0.0, 1.0) * _last);

  /// Position (0..1) at lap time [ms]; null after the end of the lap.
  double? posAt(double ms) {
    if (x.length < 2 || ms > time.last) return null;
    var lo = 0, hi = _last;
    while (hi - lo > 1) {
      final mid = (lo + hi) ~/ 2;
      time[mid] <= ms ? lo = mid : hi = mid;
    }
    final span = time[hi] - time[lo];
    final t = span <= 0 ? 0.0 : ((ms - time[lo]) / span).clamp(0.0, 1.0);
    return (lo + t) / _last;
  }

  /// The car at [pos] (0..1); null without data.
  CarPose? poseAt(double pos) {
    if (x.length < 2) return null;
    final i = pos.clamp(0.0, 1.0) * _last;
    final a = math.max(0, i.floor() - 1), b = math.min(_last, i.floor() + 2);
    final travel = math.atan2(z[b] - z[a], x[b] - x[a]);
    return CarPose(
      x: _lerp(x, i),
      z: _lerp(z, i),
      heading: headingMeasured ? _lerp(heading, i) : travel,
      travel: travel,
      slide: headingMeasured
          ? rearSlide(from: (x[a], z[a], heading[a]), to: (x[b], z[b], heading[b]), rearAxle: shape.rearAxle)
          : 0,
      headingMeasured: headingMeasured,
      shape: shape,
    );
  }
}

/// Edges of the asphalt, point by point around the lap, m.
@freezed
abstract class TrackEdges with _$TrackEdges {
  const factory TrackEdges({
    required Float32List leftX,
    required Float32List leftZ,
    required Float32List rightX,
    required Float32List rightZ,
  }) = _TrackEdges;
}

/// What surrounds the live car: the track edges and the best lap to race.
@freezed
abstract class LiveTrack with _$LiveTrack {
  const factory LiveTrack({TrackEdges? edges, CarTrace? best}) = _LiveTrack;
}
