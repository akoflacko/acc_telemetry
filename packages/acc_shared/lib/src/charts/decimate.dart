import 'dart:typed_data';
import 'dart:ui';

/// Builds a polyline of [values] (evenly spaced over `0..width`) scaled into
/// [rect]. With more points than pixels, each pixel column draws the min and
/// max of its points (a vertical stroke), so 2000+ points cost ~2×width lines
/// and no peak is lost.
Path decimatedPath(Float32List values, Rect rect, double minY, double maxY) {
  final path = Path();
  final n = values.length;
  if (n == 0) return path;
  final span = (maxY - minY).abs() < 1e-9 ? 1.0 : maxY - minY;
  double y(double v) => rect.bottom - ((v - minY) / span).clamp(-0.05, 1.05) * rect.height;
  double x(int i) => rect.left + (n == 1 ? 0 : i / (n - 1) * rect.width);
  final columns = rect.width.ceil().clamp(1, 1 << 20);
  if (n <= columns * 2) {
    path.moveTo(x(0), y(values[0]));
    for (var i = 1; i < n; i++) {
      path.lineTo(x(i), y(values[i]));
    }
    return path;
  }
  var started = false;
  for (var c = 0; c < columns; c++) {
    final a = (c * n) ~/ columns;
    final b = ((c + 1) * n) ~/ columns;
    if (b <= a) continue;
    var lo = values[a];
    var hi = values[a];
    for (var i = a + 1; i < b; i++) {
      final v = values[i];
      if (v < lo) lo = v;
      if (v > hi) hi = v;
    }
    final px = rect.left + (c + 0.5) / columns * rect.width;
    final first = values[a];
    if (!started) {
      path.moveTo(px, y(first));
      started = true;
    } else {
      path.lineTo(px, y(first));
    }
    path
      ..lineTo(px, y(lo))
      ..lineTo(px, y(hi))
      ..lineTo(px, y(values[b - 1]));
  }
  return path;
}

/// Min and max of [values].
(double, double) range(Iterable<Float32List> values) {
  var lo = double.infinity;
  var hi = double.negativeInfinity;
  for (final v in values) {
    for (final x in v) {
      if (x < lo) lo = x;
      if (x > hi) hi = x;
    }
  }
  if (!lo.isFinite || !hi.isFinite) return (0, 1);
  return (lo, hi);
}

/// Caches built paths per data list and size: painters are recreated on every
/// rebuild, but the data rarely changes.
class PathCache {
  final _cache = Expando<Map<String, Path>>('paths');

  Path get(Float32List values, Rect rect, double minY, double maxY) {
    final perData = _cache[values] ??= <String, Path>{};
    final key = '${rect.width.round()}x${rect.height.round()}@${rect.left.round()},${rect.top.round()}:$minY:$maxY';
    if (perData.length > 8) perData.clear();
    return perData[key] ??= decimatedPath(values, rect, minY, maxY);
  }
}
