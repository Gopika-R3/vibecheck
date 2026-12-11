import 'package:flutter/material.dart';

abstract final class AppTheme {
  static const Color _canvas = Color(0xFF0A0A0B);
  static const Color _surface = Color(0xFF151517);
  static const Color _surfaceElevated = Color(0xFF1C1C1F);
  static const Color _outline = Color(0xFF2B2B2F);
  static const Color _primary = Color(0xFFA78BFA);
  static const Color _text = Color(0xFFF5F5F5);
  static const Color _muted = Color(0xFF9A9AA2);

  static ThemeData get dark {
    final colorScheme = const ColorScheme.dark(
      primary: _primary,
      onPrimary: Color(0xFF1C103D),
      secondary: Color(0xFF75D9C2),
      surface: _surface,
      onSurface: _text,
      outline: _outline,
      error: Color(0xFFFFB4AB),
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: _canvas,
      fontFamily: 'Roboto',
      splashFactory: InkSparkle.splashFactory,
      appBarTheme: const AppBarTheme(backgroundColor: _canvas, elevation: 0),
      cardTheme: CardThemeData(
        color: _surface,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: _outline),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: _surfaceElevated,
        hintStyle: const TextStyle(color: _muted),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: _outline),
        ),
      ),
      navigationBarTheme: const NavigationBarThemeData(
        backgroundColor: Color(0xE6151517),
        indicatorColor: Color(0x332B1A60),
        labelTextStyle: WidgetStatePropertyAll(TextStyle(fontSize: 12)),
      ),
      textTheme: const TextTheme(
        displaySmall: TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.w700,
          letterSpacing: -1.2,
        ),
        headlineSmall: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.4,
        ),
        titleLarge: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        titleMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        bodyMedium: TextStyle(fontSize: 14, color: _muted, height: 1.45),
      ),
    );
  }
}
