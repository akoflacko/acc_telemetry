import 'package:flutter/material.dart';

/// Colours of the dashboard. Dark background, saturated signal colours.
abstract final class Palette {
  /// Bundled font family (pubspec.yaml), used by the theme and the painters.
  static const font = 'Roboto';

  static const background = Color(0xFF07090C);
  static const panel = Color(0xFF12161C);
  static const panelBorder = Color(0xFF232A33);
  static const text = Color(0xFFE8ECF1);
  static const textDim = Color(0xFF7C8794);
  static const green = Color(0xFF2BD96B);
  static const amber = Color(0xFFFFB020);
  static const red = Color(0xFFFF3B3B);
  static const blue = Color(0xFF3B8BFF);
  static const cyan = Color(0xFF35D0E0);
  static const off = Color(0xFF1C222A);

  /// Target window for hot tyre pressure, psi.
  static const pressureLow = 26.0;
  static const pressureHigh = 27.0;

  /// Tyre pressure: blue under target, green 26–27 psi, amber/red above.
  static Color tyrePressure(double psi) => switch (psi) {
    <= 0 => textDim,
    < pressureLow - 0.6 => blue,
    < pressureLow => cyan,
    <= pressureHigh => green,
    <= pressureHigh + 0.6 => amber,
    _ => red,
  };

  /// Tyre core temperature, °C: GT3 slicks work at roughly 80–95 °C.
  static Color tyreTemp(double c) => switch (c) {
    <= 0 => off,
    < 65 => const Color(0xFF1D4FA3),
    < 80 => const Color(0xFF1F8A8A),
    <= 95 => const Color(0xFF1E8C4A),
    <= 105 => const Color(0xFFB37400),
    _ => const Color(0xFFB32020),
  };

  /// Brake disc temperature, °C.
  static Color brakeTemp(double c) => switch (c) {
    < 200 => blue,
    <= 650 => green,
    <= 800 => amber,
    _ => red,
  };
}

ThemeData darkTheme() {
  final scheme = ColorScheme.fromSeed(
    seedColor: Palette.green,
    brightness: Brightness.dark,
    surface: Palette.background,
  );
  return ThemeData(
    fontFamily: Palette.font,
    colorScheme: scheme,
    scaffoldBackgroundColor: Palette.background,
    useMaterial3: true,
    inputDecorationTheme: const InputDecorationTheme(border: OutlineInputBorder()),
  );
}
