import 'package:acc_dashboard/src/core/palette.dart';
import 'package:acc_dashboard/src/feature/telemetry/domain/telemetry.dart';
import 'package:flutter/material.dart';

/// Four tyres: fill colour = core temperature, big number = pressure coloured
/// against the 26–27 psi window, small line = core and brake temperature.
class TyresPainter extends CustomPainter {
  const TyresPainter({required this.pressure, required this.coreTemp, required this.brakeTemp});

  final Wheels pressure;
  final Wheels coreTemp;
  final Wheels brakeTemp;

  @override
  void paint(Canvas canvas, Size size) {
    const gap = 8.0;
    final w = (size.width - gap) / 2;
    final h = (size.height - gap) / 2;
    final p = pressure.values;
    final t = coreTemp.values;
    final b = brakeTemp.values;
    for (var i = 0; i < 4; i++) {
      final rect = Rect.fromLTWH((i % 2) * (w + gap), (i ~/ 2) * (h + gap), w, h);
      _tyre(canvas, rect, p[i], t[i], b[i]);
    }
  }

  void _tyre(Canvas canvas, Rect rect, double psi, double core, double brake) {
    final rrect = RRect.fromRectAndRadius(rect, Radius.circular(rect.shortestSide * 0.12));
    canvas
      ..drawRRect(rrect, Paint()..color = Palette.panel)
      // Temperature tints the tyre; the pressure colour stays readable on top.
      ..drawRRect(rrect, Paint()..color = Palette.tyreTemp(core).withValues(alpha: 0.55))
      ..drawRRect(
        rrect,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3
          ..color = Palette.tyrePressure(psi),
      );
    final text = TextPainter(
      text: TextSpan(
        children: [
          TextSpan(
            text: psi > 0 ? psi.toStringAsFixed(1) : '--.-',
            style: TextStyle(
              fontFamily: Palette.font,
              color: Palette.tyrePressure(psi) == Palette.green ? Palette.text : Palette.tyrePressure(psi),
              shadows: const [Shadow(blurRadius: 6)],
              fontSize: rect.height * 0.30,
              fontWeight: FontWeight.w800,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
          TextSpan(
            text: '\n${core.round()}°C  ',
            style: TextStyle(fontFamily: Palette.font, color: Palette.text, fontSize: rect.height * 0.14),
          ),
          TextSpan(
            text: '${brake.round()}°',
            style: TextStyle(fontFamily: Palette.font, color: Palette.brakeTemp(brake), fontSize: rect.height * 0.14),
          ),
        ],
      ),
      textAlign: TextAlign.center,
      textDirection: TextDirection.ltr,
    )..layout(maxWidth: rect.width);
    text.paint(canvas, rect.center - Offset(text.width / 2, text.height / 2));
    text.dispose();
  }

  @override
  bool shouldRepaint(TyresPainter old) =>
      old.pressure != pressure || old.coreTemp != coreTemp || old.brakeTemp != brakeTemp;
}
