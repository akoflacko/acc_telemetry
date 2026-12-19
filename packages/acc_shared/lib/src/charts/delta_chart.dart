import 'dart:typed_data';

import 'package:acc_shared/src/charts/decimate.dart';
import 'package:flutter/material.dart';

/// Delta to the reference over the lap: green below zero (gaining), red
/// above (losing). Values in ms, shown in seconds.
class DeltaChart extends StatelessWidget {
  const DeltaChart({required this.deltaMs, this.highlight, this.cursor, this.onCursor, super.key});

  final Float32List deltaMs;
  final (double, double)? highlight;
  final double? cursor;
  final ValueChanged<double?>? onCursor;

  static const gain = Color(0xFF2BD96B);
  static const loss = Color(0xFFFF4D4D);

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, c) => MouseRegion(
      onHover: (e) => onCursor?.call(((e.localPosition.dx - 44) / (c.maxWidth - 44)).clamp(0.0, 1.0)),
      onExit: (_) => onCursor?.call(null),
      child: CustomPaint(
        size: Size.infinite,
        painter: _DeltaPainter(
          deltaMs: deltaMs,
          highlight: highlight,
          cursor: cursor,
          textColor: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
      ),
    ),
  );
}

class _DeltaPainter extends CustomPainter {
  _DeltaPainter({required this.deltaMs, required this.highlight, required this.cursor, required this.textColor});

  final Float32List deltaMs;
  final (double, double)? highlight;
  final double? cursor;
  final Color textColor;
  static final _cache = PathCache();

  void _text(Canvas canvas, String s, Offset at, Color color, {bool right = false}) {
    final tp = TextPainter(
      text: TextSpan(
        text: s,
        style: TextStyle(color: color, fontSize: 11),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    tp.paint(canvas, right ? at - Offset(tp.width, 0) : at);
    tp.dispose();
  }

  @override
  void paint(Canvas canvas, Size size) {
    final plot = Rect.fromLTRB(44, 18, size.width, size.height - 4);
    if (plot.width <= 0 || deltaMs.isEmpty) return;
    final (lo, hi) = range([deltaMs]);
    final extent = [lo.abs(), hi.abs(), 100.0].reduce((a, b) => a > b ? a : b);
    final zeroY = plot.center.dy;
    _text(canvas, 'Дельта к эталону, с', Offset(plot.left, 2), textColor);
    for (final v in [extent, 0.0, -extent]) {
      final y = zeroY - v / extent * plot.height / 2;
      canvas.drawLine(
        Offset(plot.left, y),
        Offset(plot.right, y),
        Paint()..color = textColor.withValues(alpha: v == 0 ? 0.5 : 0.15),
      );
      _text(canvas, (v / 1000).toStringAsFixed(2), Offset(plot.left - 4, y - 7), textColor, right: true);
    }
    if (highlight case (final a, final b)) {
      final fill = Paint()..color = const Color(0x334F9DFF);
      double x(double p) => plot.left + p * plot.width;
      if (a <= b) {
        canvas.drawRect(Rect.fromLTRB(x(a), plot.top, x(b), plot.bottom), fill);
      } else {
        canvas
          ..drawRect(Rect.fromLTRB(x(a), plot.top, plot.right, plot.bottom), fill)
          ..drawRect(Rect.fromLTRB(plot.left, plot.top, x(b), plot.bottom), fill);
      }
    }
    final path = _cache.get(deltaMs, plot, -extent, extent);
    final area = Path.from(path)
      ..lineTo(plot.right, zeroY)
      ..lineTo(plot.left, zeroY)
      ..close();
    canvas
      ..save()
      ..clipRect(Rect.fromLTRB(plot.left, plot.top, plot.right, zeroY))
      ..drawPath(area, Paint()..color = DeltaChart.loss.withValues(alpha: 0.25))
      ..drawPath(
        path,
        Paint()
          ..color = DeltaChart.loss
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.5,
      )
      ..restore()
      ..save()
      ..clipRect(Rect.fromLTRB(plot.left, zeroY, plot.right, plot.bottom))
      ..drawPath(area, Paint()..color = DeltaChart.gain.withValues(alpha: 0.25))
      ..drawPath(
        path,
        Paint()
          ..color = DeltaChart.gain
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.5,
      )
      ..restore();
    if (cursor case final c?) {
      final x = plot.left + c * plot.width;
      canvas.drawLine(Offset(x, plot.top), Offset(x, plot.bottom), Paint()..color = textColor.withValues(alpha: 0.7));
      final i = (c * (deltaMs.length - 1)).round();
      final v = deltaMs[i];
      _text(
        canvas,
        '${v >= 0 ? '+' : ''}${(v / 1000).toStringAsFixed(3)}',
        Offset(x + 4, plot.top + 2),
        v > 0 ? DeltaChart.loss : DeltaChart.gain,
      );
    }
  }

  @override
  bool shouldRepaint(_DeltaPainter old) =>
      !identical(old.deltaMs, deltaMs) ||
      old.highlight != highlight ||
      old.cursor != cursor ||
      old.textColor != textColor;
}
