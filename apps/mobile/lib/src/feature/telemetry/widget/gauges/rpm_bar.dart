import 'package:acc_dashboard/src/core/palette.dart';
import 'package:acc_dashboard/src/feature/telemetry/domain/dashboard.dart';
import 'package:flutter/material.dart';

/// Segmented rev bar with a shift indicator that blinks at the limiter.
///
/// The blink animation runs only while [shiftLight] is [ShiftLight.shift];
/// otherwise nothing ticks.
class RpmBar extends StatefulWidget {
  const RpmBar({required this.ratio, required this.shiftLight, required this.rpm, super.key});

  /// rpm / maxRpm, 0..1.
  final double ratio;
  final ShiftLight shiftLight;
  final int rpm;

  @override
  State<RpmBar> createState() => _RpmBarState();
}

class _RpmBarState extends State<RpmBar> with SingleTickerProviderStateMixin {
  /// 8 Hz blink.
  late final AnimationController _blink = AnimationController(vsync: this, duration: const Duration(milliseconds: 125));

  @override
  void initState() {
    super.initState();
    _syncBlink();
  }

  @override
  void didUpdateWidget(RpmBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.shiftLight != widget.shiftLight) _syncBlink();
  }

  void _syncBlink() {
    if (widget.shiftLight == ShiftLight.shift) {
      if (!_blink.isAnimating) _blink.repeat(reverse: true);
    } else {
      _blink
        ..stop()
        ..value = 0;
    }
  }

  @override
  void dispose() {
    _blink.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => CustomPaint(
    painter: RpmBarPainter(ratio: widget.ratio, shiftLight: widget.shiftLight, rpm: widget.rpm, blink: _blink),
    size: Size.infinite,
  );
}

class RpmBarPainter extends CustomPainter {
  RpmBarPainter({required this.ratio, required this.shiftLight, required this.rpm, required this.blink})
    : super(repaint: blink);

  static const segments = 32;

  final double ratio;
  final ShiftLight shiftLight;
  final int rpm;
  final Animation<double> blink;

  static Color segmentColor(double position) => switch (position) {
    < 0.70 => Palette.green,
    < 0.90 => Palette.amber,
    _ => Palette.red,
  };

  @override
  void paint(Canvas canvas, Size size) {
    final flashOn = shiftLight == ShiftLight.shift && blink.value > 0.5;
    const gap = 3.0;
    final labelWidth = size.height * 2.6;
    final barWidth = size.width - labelWidth - gap * 2;
    final segWidth = (barWidth - gap * (segments - 1)) / segments;
    final lit = (ratio * segments).ceil();
    final paint = Paint();
    for (var i = 0; i < segments; i++) {
      final position = i / segments;
      final color = switch (shiftLight) {
        ShiftLight.shift => flashOn ? Palette.blue : Palette.off,
        _ when i < lit => segmentColor(position),
        _ => Palette.off,
      };
      paint.color = color;
      final rect = Rect.fromLTWH(i * (segWidth + gap), 0, segWidth, size.height);
      canvas.drawRRect(RRect.fromRectAndRadius(rect, const Radius.circular(2)), paint);
    }

    final label = TextPainter(
      text: TextSpan(
        text: '$rpm',
        style: TextStyle(
          fontFamily: Palette.font,
          color: shiftLight == ShiftLight.off ? Palette.text : Palette.red,
          fontSize: size.height * 0.62,
          fontWeight: FontWeight.w700,
          fontFeatures: const [FontFeature.tabularFigures()],
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout(maxWidth: labelWidth);
    label.paint(canvas, Offset(size.width - label.width, (size.height - label.height) / 2));
    label.dispose();
  }

  @override
  bool shouldRepaint(RpmBarPainter old) =>
      old.ratio != ratio || old.shiftLight != shiftLight || old.rpm != rpm || old.blink != blink;
}
