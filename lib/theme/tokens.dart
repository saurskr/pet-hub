import 'package:flutter/material.dart';

/// Colour tokens ported from saurskr/design-system (tokens/tokens.css).
/// Light = "Warm Paper", dark = "Midnight".
class Tokens {
  static const lightScheme = ColorScheme(
    brightness: Brightness.light,
    primary: Color(0xFF0F6E6E),
    onPrimary: Color(0xFFFFFFFF),
    secondary: Color(0xFF0F4C4C),
    onSecondary: Color(0xFFFFFFFF),
    error: Color(0xFFC8402F),
    onError: Color(0xFFFFFFFF),
    surface: Color(0xFFFFFDF9),
    onSurface: Color(0xFF2B2722),
    surfaceContainerHighest: Color(0xFFF1ECE2),
    outline: Color(0xFFE6DFD2),
    onSurfaceVariant: Color(0xFF7A7266),
  );
  static const lightBackground = Color(0xFFF7F4EE);

  static const darkScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: Color(0xFF6EA8FF),
    onPrimary: Color(0xFF0B1220),
    secondary: Color(0xFF5CB3FF),
    onSecondary: Color(0xFF0B1220),
    error: Color(0xFFFF6B6B),
    onError: Color(0xFF0B1220),
    surface: Color(0xFF181F2E),
    onSurface: Color(0xFFE7EBF3),
    surfaceContainerHighest: Color(0xFF212A3D),
    outline: Color(0xFF2A3347),
    onSurfaceVariant: Color(0xFF9AA5BA),
  );
  static const darkBackground = Color(0xFF0F1420);
}
