import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

abstract final class AppTheme {
  static const Color ink = Color(0xFF1A2421);
  static const Color paper = Color(0xFFF6F3EC);
  static const Color pine = Color(0xFF1E4F46);
  static const Color muted = Color(0xFF5C665F);
  static const Color line = Color(0xFFD9D3C7);
  static const Color danger = Color(0xFF8E3B32);
  static const Color buttonBorder = Color(0xFF747775);

  static ThemeData get light {
    final base = ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: paper,
      colorScheme: const ColorScheme.light(
        primary: pine,
        onPrimary: Colors.white,
        secondary: pine,
        surface: paper,
        onSurface: ink,
        error: danger,
      ),
    );

    return base.copyWith(
      textTheme: base.textTheme.apply(bodyColor: ink, displayColor: ink),
      splashColor: pine.withValues(alpha: 0.08),
      highlightColor: pine.withValues(alpha: 0.04),
      appBarTheme: const AppBarTheme(
        backgroundColor: paper,
        foregroundColor: ink,
        elevation: 0,
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        systemOverlayStyle: SystemUiOverlayStyle.dark,
        titleTextStyle: TextStyle(
          color: ink,
          fontSize: 16,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.2,
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(foregroundColor: pine),
      ),
    );
  }

  static TextStyle brandLabel(TextTheme text) {
    return (text.labelMedium ?? const TextStyle()).copyWith(
      letterSpacing: 2.2,
      fontWeight: FontWeight.w700,
      color: pine,
    );
  }

  static TextStyle screenTitle(TextTheme text) {
    return (text.headlineMedium ?? const TextStyle()).copyWith(
      fontSize: 34,
      height: 1.08,
      fontWeight: FontWeight.w600,
      letterSpacing: -0.6,
      color: ink,
    );
  }

  static TextStyle body(TextTheme text) {
    return (text.bodyLarge ?? const TextStyle()).copyWith(
      fontSize: 16,
      height: 1.45,
      color: muted,
    );
  }
}
