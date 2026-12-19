import 'dart:typed_data';

import 'package:acc_shared/src/charts/decimate.dart';
import 'package:flutter/material.dart';

/// One line of a [LineChart].
@immutable
class ChartSeries {
  const ChartSeries({required this.values, required this.color, this.label = '', this.width = 1.5});

  /// Evenly spaced over the chart width (index i at x = i / (n − 1)).
  final Float32List values;
  final Color color;
  final String label;
  final double width;
}

/// A fast multi-series line chart (CustomPaint). Shows a highlighted x range
/// (e.g. the selected corner) and a cursor that follows the mouse.
class LineChart extends StatefulWidget {
  const LineChart({
    required this.series,
    this.title = '',
    this.unit = '',
    this.minY,
    this.maxY,
    this.highlight,
    this.cursor,
    this.onCursor,
    this.decimals = 0,
    this.zeroLine = false,
    this.xLabels = const [],
    super.key,
  });

  final List<ChartSeries> series;
  final String title;
  final String unit;
  final double? minY;
  final double? maxY;

  /// Highlighted x range, 0..1; `start > end` wraps around.
  final (double, double)? highlight;

  /// Cursor x, 0..1 (shared between charts).
  final double? cursor;
  final ValueChanged<double?>? onCursor;
  final int decimals;
  final bool zeroLine;

  /// Labels spread evenly along the x axis (e.g. days); empty = none.
  final List<String> xLabels;

  @override
  State<LineChart> createState() => _LineChartState();
}

class _LineChartState extends State<LineChart> {
  final _cache = PathCache();

  void _hover(Offset local, double width) {
    final x = ((local.dx - _LinePainter.padLeft) / (width - _LinePainter.padLeft)).clamp(0.0, 1.0);
    widget.onCursor?.call(x);
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) => MouseRegion(
      onHover: (e) => _hover(e.localPosition, constraints.maxWidth),
      onExit: (_) => widget.onCursor?.call(null),
      child: CustomPaint(
        size: Size.infinite,
        painter: _LinePainter(
          series: widget.series,
          title: widget.title,
          unit: widget.unit,
          minY: widget.minY,
          maxY: widget.maxY,
          highlight: widget.highlight,
          cursor: widget.cursor,
          decimals: widget.decimals,
          zeroLine: widget.zeroLine,
          xLabels: widget.xLabels,
          cache: _cache,
          textColor: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
      ),
    ),
  );
}

class _LinePainter extends CustomPainter {
  _LinePainter({
    required this.series,
    required this.title,
    required this.unit,
    required this.minY,
    required this.maxY,
    required this.highlight,
    required this.cursor,
    required this.decimals,
    required this.zeroLine,
    required this.xLabels,
    required this.cache,
    required this.textColor,
  });

  static const padLeft = 44.0;
  static const padTop = 18.0;
  static const padBottom = 4.0;

  final List<ChartSeries> series;
  final String title;
  final String unit;
  final double? minY;
  final double? maxY;
  final (double, double)? highlight;
  final double? cursor;
  final int decimals;
  final bool zeroLine;
  final List<String> xLabels;
  final PathCache cache;
  final Color textColor;

  void _text(Canvas canvas, String s, Offset at, {Color? color, double size = 11, bool right = false}) {
    final tp = TextPainter(
      text: TextSpan(
        text: s,
        style: TextStyle(color: color ?? textColor, fontSize: size),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    tp.paint(canvas, right ? at - Offset(tp.width, 0) : at);
    tp.dispose();
  }

  @override
  void paint(Canvas canvas, Size size) {
    final plot = Rect.fromLTRB(padLeft, padTop, size.width - 8, size.height - padBottom - (xLabels.isEmpty ? 0 : 14));
    if (plot.width <= 0 || plot.height <= 0) return;
    final (dataLo, dataHi) = range(series.map((s) => s.values));
    final lo = minY ?? dataLo;
    var hi = maxY ?? dataHi;
    if (hi - lo < 1e-6) hi = lo + 1;

    final grid = Paint()
      ..color = textColor.withValues(alpha: 0.15)
      ..strokeWidth = 1;
    for (var i = 0; i <= 3; i++) {
      final y = plot.top + plot.height * i / 3;
      canvas.drawLine(Offset(plot.left, y), Offset(plot.right, y), grid);
      final v = hi - (hi - lo) * i / 3;
      _text(canvas, v.toStringAsFixed(decimals), Offset(plot.left - 4, y - 7), right: true);
    }
    if (zeroLine && lo < 0 && hi > 0) {
      final y = plot.bottom - (0 - lo) / (hi - lo) * plot.height;
      canvas.drawLine(Offset(plot.left, y), Offset(plot.right, y), grid..color = textColor.withValues(alpha: 0.5));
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

    canvas
      ..save()
      ..clipRect(plot.inflate(2));
    for (final s in series) {
      canvas.drawPath(
        cache.get(s.values, plot, lo, hi),
        Paint()
          ..color = s.color
          ..strokeWidth = s.width
          ..style = PaintingStyle.stroke
          ..strokeJoin = StrokeJoin.round,
      );
    }
    canvas.restore();

    for (final (i, label) in xLabels.indexed) {
      final x = xLabels.length == 1 ? plot.left : plot.left + plot.width * i / (xLabels.length - 1);
      _text(canvas, label, Offset(x - (i == xLabels.length - 1 && i > 0 ? 60 : 0), plot.bottom + 2), size: 10);
    }

    var lx = plot.left;
    _text(canvas, unit.isEmpty ? title : '$title, $unit', Offset(lx, 2), size: 12);
    lx += 140;
    for (final s in series.where((s) => s.label.isNotEmpty)) {
      _text(canvas, '■ ${s.label}', Offset(lx, 2), color: s.color, size: 12);
      lx += 90;
    }

    if (cursor case final c?) {
      final x = plot.left + c * plot.width;
      canvas.drawLine(Offset(x, plot.top), Offset(x, plot.bottom), Paint()..color = textColor.withValues(alpha: 0.7));
      var ty = plot.top + 2;
      for (final s in series) {
        if (s.values.isEmpty) continue;
        final i = (c * (s.values.length - 1)).round().clamp(0, s.values.length - 1);
        _text(canvas, s.values[i].toStringAsFixed(decimals), Offset(x + 4, ty), color: s.color);
        ty += 13;
      }
    }
  }

  @override
  bool shouldRepaint(_LinePainter old) =>
      !identical(old.series, series) ||
      old.highlight != highlight ||
      old.cursor != cursor ||
      old.minY != minY ||
      old.maxY != maxY ||
      old.textColor != textColor ||
      old.xLabels != xLabels;
}
