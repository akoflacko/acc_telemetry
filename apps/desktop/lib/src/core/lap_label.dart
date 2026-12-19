import 'package:acc_shared/acc_shared.dart';

/// `Круг 5 · 1:32.345` with flags.
String lapLabel(Lap lap) {
  final tags = [
    if (lap.imported) 'импорт',
    if (lap.isBest) 'лучший',
    if (lap.flags.outLap) 'OUT',
    if (lap.flags.inLap) 'IN',
    if (lap.flags.pit) 'PIT',
    if (!lap.flags.valid) 'невалидный',
    if (!lap.flags.complete) 'неполный',
  ];
  final name = lap.imported ? '${lap.carModel} (импорт)' : 'Круг ${lap.lapNumber}';
  return '$name · ${formatLapTime(lap.lapTime)}${tags.isEmpty ? '' : ' · ${tags.join(', ')}'}';
}

/// "2026-12-19 14:05" in local time.
String formatDateTime(DateTime t) {
  String two(int v) => v.toString().padLeft(2, '0');
  return '${t.year}-${two(t.month)}-${two(t.day)} ${two(t.hour)}:${two(t.minute)}';
}
