import 'package:acc_shared/acc_shared.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  // The delta at the line of 1:53.877 against 1:53.245, as computed in 32-bit floats.
  test('deltas and times round to the millisecond', () {
    expect(formatDeltaTime(const Duration(microseconds: 631992)), '+0.632');
    expect(formatDeltaTime(const Duration(microseconds: -631992)), '-0.632');
    expect(formatDeltaTime(const Duration(microseconds: 300)), '±0.000');
    expect(formatLapTime(const Duration(microseconds: 113244992)), '1:53.245');
  });
}
