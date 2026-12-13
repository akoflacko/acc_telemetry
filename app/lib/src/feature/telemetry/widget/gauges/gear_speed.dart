import 'package:acc_dashboard/src/core/palette.dart';
import 'package:flutter/material.dart';

/// The big gear letter with the speed under it.
class GearSpeedPainter extends CustomPainter {
  const GearSpeedPainter({required this.gear, required this.speedKmh, required this.shift});

  final String gear;
  final int speedKmh;
  final bool shift;

  @override
  void paint(Canvas canvas, Size size) {
    final gearText = TextPainter(
      text: TextSpan(
        text: gear,
        style: TextStyle(
          fontFamily: Palette.font,
          color: shift ? Palette.red : Palette.text,
          fontSize: size.height * 0.72,
          height: 1,
          fontWeight: FontWeight.w800,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout(maxWidth: size.width);
    final speedText = TextPainter(
      text: TextSpan(
        children: [
          TextSpan(
            text: '$speedKmh',
            style: TextStyle(
              fontFamily: Palette.font,
              color: Palette.text,
              fontSize: size.height * 0.16,
              fontWeight: FontWeight.w700,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
          TextSpan(
            text: ' km/h',
            style: TextStyle(fontFamily: Palette.font, color: Palette.textDim, fontSize: size.height * 0.07),
          ),
        ],
      ),
      textDirection: TextDirection.ltr,
    )..layout(maxWidth: size.width);
    final total = gearText.height + speedText.height;
    var y = (size.height - total) / 2;
    gearText.paint(canvas, Offset((size.width - gearText.width) / 2, y));
    y += gearText.height;
    speedText.paint(canvas, Offset((size.width - speedText.width) / 2, y));
    gearText.dispose();
    speedText.dispose();
  }

  @override
  bool shouldRepaint(GearSpeedPainter old) => old.gear != gear || old.speedKmh != speedKmh || old.shift != shift;
}
