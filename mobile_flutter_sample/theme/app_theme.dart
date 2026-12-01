import 'package:flutter/material.dart';
import 'app_tokens.dart';

/// Centralized Light & Dark ThemeData for EduPulse LMS.
class AppTheme {
  AppTheme._();

  static const List<String> _fontFallback = [
    'Inter',
    'Plus Jakarta Sans',
    'SF Pro Display',
    'Roboto',
    'sans-serif',
  ];

  static ThemeData light() => _buildTheme(AppTokens.light, Brightness.light);
  static ThemeData dark() => _buildTheme(AppTokens.dark, Brightness.dark);

  static ThemeData _buildTheme(AppTokens tokens, Brightness brightness) {
    final base = ThemeData(
      useMaterial3: true,
      brightness: brightness,
      scaffoldBackgroundColor: tokens.canvas,
      colorScheme: ColorScheme(
        brightness: brightness,
        primary: tokens.skyAccent,
        onPrimary: Colors.white,
        secondary: tokens.mintAccent,
        onSecondary: tokens.ink,
        tertiary: tokens.pinkAccent,
        onTertiary: Colors.white,
        error: const Color(0xFFEF4444),
        onError: Colors.white,
        surface: tokens.surface,
        onSurface: tokens.ink,
      ),
      extensions: [tokens],
    );

    return base.copyWith(
      textTheme: TextTheme(
        displaySmall: TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.w800,
          letterSpacing: -0.6,
          color: tokens.ink,
          fontFamilyFallback: _fontFallback,
        ),
        headlineMedium: TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.4,
          color: tokens.ink,
          fontFamilyFallback: _fontFallback,
        ),
        titleLarge: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w700,
          letterSpacing: -0.2,
          color: tokens.ink,
          fontFamilyFallback: _fontFallback,
        ),
        titleMedium: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: tokens.ink,
          fontFamilyFallback: _fontFallback,
        ),
        bodyLarge: TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w400,
          color: tokens.ink,
          fontFamilyFallback: _fontFallback,
        ),
        bodyMedium: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w400,
          color: tokens.inkMuted,
          fontFamilyFallback: _fontFallback,
        ),
        labelLarge: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: tokens.ink,
          fontFamilyFallback: _fontFallback,
        ),
        labelSmall: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.2,
          color: tokens.inkMuted,
          fontFamilyFallback: _fontFallback,
        ),
      ),
      dividerColor: tokens.border,
      cardColor: tokens.surface,
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: tokens.surface,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppTokens.r16),
          borderSide: BorderSide(color: tokens.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppTokens.r16),
          borderSide: BorderSide(color: tokens.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppTokens.r16),
          borderSide: BorderSide(color: tokens.skyAccent, width: 1.5),
        ),
      ),
    );
  }
}
