import 'package:acc_dashboard/src/core/palette.dart';
import 'package:flutter/material.dart';

/// Fuel: level bar against the tank size, litres and laps left.
class FuelBarPainter extends CustomPainter {
  const FuelBarPainter({required this.fuel, required this.maxFuel, required this.lapsLeft});

  /// litres
  final double fuel;

  /// litres; 0 = unknown
  final double maxFuel;

  /// null = consumption not known yet
  final double? lapsLeft;

  static Color colorOf(double? laps) => switch (laps) {
    null => Palette.textDim,
    < 2 => Palette.red,
    < 5 => Palette.amber,
    _ => Palette.green,
  };

  @override
  void paint(Canvas canvas, Size size) {
    final barHeight = size.height * 0.3;
    final track = Rect.fromLTWH(0, size.height - barHeight, size.width, barHeight);
    canvas.drawRRect(RRect.fromRectAndRadius(track, const Radius.circular(3)), Paint()..color = Palette.off);
    final level = maxFuel > 0 ? (fuel / maxFuel).clamp(0.0, 1.0) : 0.0;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(track.left, track.top, track.width * level, track.height),
        const Radius.circular(3),
      ),
      Paint()..color = colorOf(lapsLeft),
    );
    final fontSize = (size.height - barHeight) * 0.62;
    final text = TextPainter(
      text: TextSpan(
        children: [
          TextSpan(
            text: '${fuel.toStringAsFixed(1)} L',
            style: TextStyle(
              fontFamily: Palette.font,
              color: Palette.text,
              fontSize: fontSize,
              fontWeight: FontWeight.w700,
            ),
          ),
          TextSpan(
            text: lapsLeft == null ? '   -- laps' : '   ${lapsLeft!.toStringAsFixed(1)} laps',
            style: TextStyle(
              fontFamily: Palette.font,
              color: colorOf(lapsLeft),
              fontSize: fontSize,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
      textDirection: TextDirection.ltr,
    )..layout(maxWidth: size.width);
    text.paint(canvas, Offset(0, (size.height - barHeight - text.height) / 2));
    text.dispose();
  }

  @override
  bool shouldRepaint(FuelBarPainter old) => old.fuel != fuel || old.maxFuel != maxFuel || old.lapsLeft != lapsLeft;
}
