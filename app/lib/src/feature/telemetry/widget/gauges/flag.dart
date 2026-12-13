import 'package:acc_dashboard/src/core/palette.dart';
import 'package:acc_dashboard/src/feature/telemetry/domain/telemetry.dart';
import 'package:flutter/material.dart';

/// The current flag as a coloured badge.
class FlagPainter extends CustomPainter {
  const FlagPainter(this.flag);

  final RaceFlag flag;

  static Color colorOf(RaceFlag flag) => switch (flag) {
    RaceFlag.none => Palette.off,
    RaceFlag.blue => Palette.blue,
    RaceFlag.yellow => const Color(0xFFFFD60A),
    RaceFlag.black => const Color(0xFF000000),
    RaceFlag.white => const Color(0xFFFFFFFF),
    RaceFlag.checkered => const Color(0xFFFFFFFF),
    RaceFlag.penalty => Palette.red,
    RaceFlag.green => Palette.green,
    RaceFlag.orange => const Color(0xFFFF7A00),
  };

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    final rrect = RRect.fromRectAndRadius(rect, const Radius.circular(4));
    canvas
      ..save()
      ..clipRRect(rrect)
      ..drawRect(rect, Paint()..color = colorOf(flag));
    if (flag == RaceFlag.checkered) {
      final cell = size.height / 3;
      final black = Paint()..color = const Color(0xFF000000);
      for (var y = 0; y * cell < size.height; y++) {
        for (var x = 0; x * cell < size.width; x++) {
          if ((x + y).isOdd) canvas.drawRect(Rect.fromLTWH(x * cell, y * cell, cell, cell), black);
        }
      }
    }
    if (flag == RaceFlag.black) {
      canvas.drawRRect(
        rrect.deflate(1),
        Paint()
          ..style = PaintingStyle.stroke
          ..color = Palette.textDim,
      );
    }
    canvas.restore();
    final label = flag == RaceFlag.none ? '' : flag.name.toUpperCase();
    final dark = const {RaceFlag.yellow, RaceFlag.white, RaceFlag.green, RaceFlag.orange}.contains(flag);
    final text = TextPainter(
      text: TextSpan(
        text: label,
        style: TextStyle(
          fontFamily: Palette.font,
          color: dark ? const Color(0xFF000000) : const Color(0xFFFFFFFF),
          fontSize: size.height * 0.5,
          fontWeight: FontWeight.w800,
          backgroundColor: flag == RaceFlag.checkered ? const Color(0xCC000000) : null,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout(maxWidth: size.width);
    text.paint(canvas, Offset((size.width - text.width) / 2, (size.height - text.height) / 2));
    text.dispose();
  }

  @override
  bool shouldRepaint(FlagPainter old) => old.flag != flag;
}
