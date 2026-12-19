import 'package:flutter/material.dart';

/// Colours of the desktop app (dark).
abstract final class Palette {
  static const background = Color(0xFF0B0E12);
  static const panel = Color(0xFF141920);
  static const panelBorder = Color(0xFF242C36);
  static const text = Color(0xFFE8ECF1);
  static const textDim = Color(0xFF7C8794);
  static const green = Color(0xFF2BD96B);
  static const amber = Color(0xFFFFB020);
  static const red = Color(0xFFFF3B3B);
  static const blue = Color(0xFF3B8BFF);
  static const cyan = Color(0xFF35D0E0);
}

ThemeData darkTheme() => ThemeData(
  colorScheme: ColorScheme.fromSeed(seedColor: Palette.green, brightness: Brightness.dark, surface: Palette.background),
  scaffoldBackgroundColor: Palette.background,
  cardTheme: const CardThemeData(
    color: Palette.panel,
    shape: RoundedRectangleBorder(
      side: BorderSide(color: Palette.panelBorder),
      borderRadius: BorderRadius.all(Radius.circular(10)),
    ),
    margin: EdgeInsets.zero,
  ),
  inputDecorationTheme: const InputDecorationTheme(border: OutlineInputBorder()),
  useMaterial3: true,
);
