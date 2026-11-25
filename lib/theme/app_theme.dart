import 'package:flutter/material.dart';

class Palette {
  final Color pri, bg, card, txt, mut, bd, chip;
  const Palette(this.pri, this.bg, this.card, this.txt, this.mut, this.bd, this.chip);
  static const light = Palette(Color(0xFF1F3A9E), Color(0xFFF5F7FF), Colors.white, Color(0xFF14183A), Color(0xFF7B809E), Color(0xFFE3E7FA), Color(0xFFEAEEFF));
  static const dark = Palette(Color(0xFF5B7CFF), Color(0xFF0D1230), Color(0xFF161C42), Color(0xFFEEF0FF), Color(0xFF9AA0C8), Color(0xFF262D5E), Color(0xFF1D2552));
}

extension PaletteX on BuildContext {
  bool get isDark => Theme.of(this).brightness == Brightness.dark;
  Palette get pal => isDark ? Palette.dark : Palette.light;
}

ThemeData buildTheme(bool dark) {
  final p = dark ? Palette.dark : Palette.light;
  final b = dark ? Brightness.dark : Brightness.light;
  final base = ThemeData(
    useMaterial3: true,
    brightness: b,
    scaffoldBackgroundColor: p.bg,
    colorScheme: ColorScheme.fromSeed(seedColor: p.pri, brightness: b).copyWith(primary: p.pri, surface: p.card, onSurface: p.txt),
    navigationBarTheme: NavigationBarThemeData(backgroundColor: p.card, indicatorColor: p.chip),
  );
  return base.copyWith(textTheme: base.textTheme.apply(bodyColor: p.txt, displayColor: p.txt));
}
