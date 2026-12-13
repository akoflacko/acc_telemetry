import 'package:acc_dashboard/src/core/format.dart';
import 'package:acc_dashboard/src/core/palette.dart';
import 'package:flutter/material.dart';

/// Delta to the best lap: a bar growing from the centre, green to the left
/// when faster, red to the right when slower, with the value on top.
class DeltaBarPainter extends CustomPainter {
  const DeltaBarPainter({required this.delta, required this.available});

  /// Full scale of the bar.
  static const range = Duration(seconds: 2);

  final Duration delta;

  /// False until a best lap exists.
  final bool available;

  static Color colorOf(Duration delta) =>
      delta.isNegative ? Palette.green : (delta == Duration.zero ? Palette.text : Palette.red);

  @override
  void paint(Canvas canvas, Size size) {
    final barHeight = size.height * 0.22;
    final track = Rect.fromLTWH(0, size.height - barHeight, size.width, barHeight);
    canvas.drawRRect(RRect.fromRectAndRadius(track, const Radius.circular(3)), Paint()..color = Palette.off);
    final color = colorOf(delta);
    if (available) {
      final k = (delta.inMilliseconds / range.inMilliseconds).clamp(-1.0, 1.0);
      final center = size.width / 2;
      final end = center + k * center;
      final bar = Rect.fromLTRB(k < 0 ? end : center, track.top, k < 0 ? center : end, track.bottom);
      canvas.drawRect(bar, Paint()..color = color);
    }
    canvas.drawRect(
      Rect.fromCenter(center: Offset(size.width / 2, track.center.dy), width: 2, height: barHeight + 6),
      Paint()..color = Palette.textDim,
    );
    final text = TextPainter(
      text: TextSpan(
        text: available ? formatDelta(delta) : '-.---',
        style: TextStyle(
          fontFamily: Palette.font,
          color: available ? color : Palette.textDim,
          fontSize: (size.height - barHeight) * 0.78,
          fontWeight: FontWeight.w800,
          fontFeatures: const [FontFeature.tabularFigures()],
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout(maxWidth: size.width);
    text.paint(canvas, Offset((size.width - text.width) / 2, (size.height - barHeight - text.height) / 2));
    text.dispose();
  }

  @override
  bool shouldRepaint(DeltaBarPainter old) => old.delta != delta || old.available != available;
}
