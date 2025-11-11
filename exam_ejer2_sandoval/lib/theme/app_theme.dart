import 'package:flutter/material.dart';

class AppTheme {
  // Simple light color scheme using a seed color
  static final ColorScheme _light = ColorScheme.fromSeed(seedColor: Colors.blue);

  // Simple dark color scheme
  static final ColorScheme _dark = ColorScheme.fromSeed(seedColor: Colors.blue, brightness: Brightness.dark);

  static ThemeData light() {
    return ThemeData(
      colorScheme: _light,
      useMaterial3: true,
  scaffoldBackgroundColor: _light.surface,
      appBarTheme: AppBarTheme(
        backgroundColor: _light.primary,
        foregroundColor: _light.onPrimary,
        elevation: 0,
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.0)),
  filled: true,
  fillColor: _light.surfaceContainerHighest.withAlpha(13),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: _light.primary,
          foregroundColor: _light.onPrimary,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
        ),
      ),
    );
  }

  static ThemeData dark() {
    return ThemeData(
      colorScheme: _dark,
      useMaterial3: true,
  scaffoldBackgroundColor: _dark.surface,
      appBarTheme: AppBarTheme(
        backgroundColor: _dark.primary,
        foregroundColor: _dark.onPrimary,
        elevation: 0,
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.0)),
  filled: true,
  fillColor: _dark.surfaceContainerHighest.withAlpha(8),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: _dark.primary,
          foregroundColor: _dark.onPrimary,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
        ),
      ),
    );
  }
}
