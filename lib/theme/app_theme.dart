import 'package:flutter/material.dart';
import 'tokens.dart';

ThemeData buildTheme(Brightness b) {
  final light = b == Brightness.light;
  return ThemeData(
    useMaterial3: true,
    colorScheme: light ? Tokens.lightScheme : Tokens.darkScheme,
    scaffoldBackgroundColor:
        light ? Tokens.lightBackground : Tokens.darkBackground,
    appBarTheme: AppBarTheme(
      backgroundColor: light ? const Color(0xFF0F4C4C) : const Color(0xFF0A0E17),
      foregroundColor: light ? Colors.white : const Color(0xFFE7EBF3),
    ),
  );
}
