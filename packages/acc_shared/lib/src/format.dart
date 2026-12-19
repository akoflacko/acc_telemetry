/// Lap time as `m:ss.mmm`; `--:--.---` when unknown.
String formatLapTime(Duration? d) {
  if (d == null || d <= Duration.zero) return '--:--.---';
  final ms = (d.inMicroseconds / 1000).round();
  final minutes = ms ~/ 60000;
  final seconds = (ms ~/ 1000) % 60;
  final millis = ms % 1000;
  return '$minutes:${seconds.toString().padLeft(2, '0')}.${millis.toString().padLeft(3, '0')}';
}

/// Signed seconds, e.g. `+0.432` / `-1.205`.
String formatDeltaTime(Duration d) {
  final ms = (d.inMicroseconds / 1000).round();
  final sign = ms > 0 ? '+' : (ms < 0 ? '-' : '±');
  final abs = ms.abs();
  return '$sign${abs ~/ 1000}.${(abs % 1000).toString().padLeft(3, '0')}';
}
