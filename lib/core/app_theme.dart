import 'package:flutter/material.dart';

class AppTheme {
  static const _brandGreen = Color(0xFF13A65A);
  static const _brandGold = Color(0xFFF0C14B);

  static ThemeData get light {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: _brandGreen,
      primary: _brandGreen,
      secondary: _brandGold,
      surface: const Color(0xFFF7F7F7),
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: colorScheme.surface,
      appBarTheme: const AppBarTheme(
        centerTitle: true,
        backgroundColor: Colors.white,
      ),
      cardTheme: const CardThemeData(
        elevation: 0,
        color: Colors.white,
        margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      ),
    );
  }
}
