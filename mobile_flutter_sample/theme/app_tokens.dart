import 'package:flutter/material.dart';

/// Centralized design tokens for EduPulse LMS (Light & Dark modes).
/// Matches `figma_design_kit/design_tokens.json` 1:1.
@immutable
class AppTokens extends ThemeExtension<AppTokens> {
  const AppTokens({
    required this.isDark,
    required this.canvas,
    required this.surface,
    required this.surfaceElevated,
    required this.border,
    required this.ink,
    required this.inkMuted,
    required this.inkSubtle,
    required this.mintSurface,
    required this.mintAccent,
    required this.mintInk,
    required this.skySurface,
    required this.skyAccent,
    required this.skyInk,
    required this.pinkSurface,
    required this.pinkAccent,
    required this.pinkInk,
    required this.amberSurface,
    required this.amberAccent,
    required this.pillActiveBg,
    required this.pillActiveFg,
    required this.cardShadow,
  });

  final bool isDark;
  final Color canvas;
  final Color surface;
  final Color surfaceElevated;
  final Color border;
  final Color ink;
  final Color inkMuted;
  final Color inkSubtle;

  final Color mintSurface;
  final Color mintAccent;
  final Color mintInk;

  final Color skySurface;
  final Color skyAccent;
  final Color skyInk;

  final Color pinkSurface;
  final Color pinkAccent;
  final Color pinkInk;

  final Color amberSurface;
  final Color amberAccent;

  final Color pillActiveBg;
  final Color pillActiveFg;
  final List<BoxShadow> cardShadow;

  // Spacing & Radius constants
  static const double sp4 = 4;
  static const double sp8 = 8;
  static const double sp12 = 12;
  static const double sp16 = 16;
  static const double sp20 = 20;
  static const double sp24 = 24;
  static const double sp32 = 32;

  static const double r12 = 12;
  static const double r16 = 16;
  static const double r20 = 20;
  static const double r24 = 24;
  static const double r28 = 28;
  static const double rPill = 999;

  static const AppTokens light = AppTokens(
    isDark: false,
    canvas: Color(0xFFF5F6F8),
    surface: Color(0xFFFFFFFF),
    surfaceElevated: Color(0xFFF9FAFB),
    border: Color(0xFFE5E7EB),
    ink: Color(0xFF0F172A),
    inkMuted: Color(0xFF475569),
    inkSubtle: Color(0xFF94A3B8),
    mintSurface: Color(0xFFD8F8B8),
    mintAccent: Color(0xFF4ADE80),
    mintInk: Color(0xFF14532D),
    skySurface: Color(0xFFDCEEFF),
    skyAccent: Color(0xFF3B82F6),
    skyInk: Color(0xFF1E3A8A),
    pinkSurface: Color(0xFFF9E2F4),
    pinkAccent: Color(0xFFEC4899),
    pinkInk: Color(0xFF831843),
    amberSurface: Color(0xFFFEF3C7),
    amberAccent: Color(0xFFF59E0B),
    pillActiveBg: Color(0xFF0F172A),
    pillActiveFg: Color(0xFFFFFFFF),
    cardShadow: [
      BoxShadow(
        color: Color(0x0D0F172A),
        blurRadius: 18,
        offset: Offset(0, 6),
      ),
    ],
  );

  static const AppTokens dark = AppTokens(
    isDark: true,
    canvas: Color(0xFF0B1120),
    surface: Color(0xFF131C31),
    surfaceElevated: Color(0xFF1E293B),
    border: Color(0xFF26334D),
    ink: Color(0xFFF8FAFC),
    inkMuted: Color(0xFF94A3B8),
    inkSubtle: Color(0xFF64748B),
    mintSurface: Color(0xFF132F25),
    mintAccent: Color(0xFF4ADE80),
    mintInk: Color(0xFFD8F8B8),
    skySurface: Color(0xFF132542),
    skyAccent: Color(0xFF3B82F6),
    skyInk: Color(0xFFDCEEFF),
    pinkSurface: Color(0xFF2E1630),
    pinkAccent: Color(0xFFEC4899),
    pinkInk: Color(0xFFF9E2F4),
    amberSurface: Color(0xFF2D2212),
    amberAccent: Color(0xFFFBBF24),
    pillActiveBg: Color(0xFFF8FAFC),
    pillActiveFg: Color(0xFF0B1120),
    cardShadow: [
      BoxShadow(
        color: Color(0x40000000),
        blurRadius: 20,
        offset: Offset(0, 8),
      ),
    ],
  );

  static AppTokens of(BuildContext context) {
    return Theme.of(context).extension<AppTokens>() ?? light;
  }

  @override
  AppTokens copyWith({
    bool? isDark,
    Color? canvas,
    Color? surface,
    Color? surfaceElevated,
    Color? border,
    Color? ink,
    Color? inkMuted,
    Color? inkSubtle,
    Color? mintSurface,
    Color? mintAccent,
    Color? mintInk,
    Color? skySurface,
    Color? skyAccent,
    Color? skyInk,
    Color? pinkSurface,
    Color? pinkAccent,
    Color? pinkInk,
    Color? amberSurface,
    Color? amberAccent,
    Color? pillActiveBg,
    Color? pillActiveFg,
    List<BoxShadow>? cardShadow,
  }) {
    return AppTokens(
      isDark: isDark ?? this.isDark,
      canvas: canvas ?? this.canvas,
      surface: surface ?? this.surface,
      surfaceElevated: surfaceElevated ?? this.surfaceElevated,
      border: border ?? this.border,
      ink: ink ?? this.ink,
      inkMuted: inkMuted ?? this.inkMuted,
      inkSubtle: inkSubtle ?? this.inkSubtle,
      mintSurface: mintSurface ?? this.mintSurface,
      mintAccent: mintAccent ?? this.mintAccent,
      mintInk: mintInk ?? this.mintInk,
      skySurface: skySurface ?? this.skySurface,
      skyAccent: skyAccent ?? this.skyAccent,
      skyInk: skyInk ?? this.skyInk,
      pinkSurface: pinkSurface ?? this.pinkSurface,
      pinkAccent: pinkAccent ?? this.pinkAccent,
      pinkInk: pinkInk ?? this.pinkInk,
      amberSurface: amberSurface ?? this.amberSurface,
      amberAccent: amberAccent ?? this.amberAccent,
      pillActiveBg: pillActiveBg ?? this.pillActiveBg,
      pillActiveFg: pillActiveFg ?? this.pillActiveFg,
      cardShadow: cardShadow ?? this.cardShadow,
    );
  }

  @override
  AppTokens lerp(ThemeExtension<AppTokens>? other, double t) {
    if (other is! AppTokens) return this;
    return AppTokens(
      isDark: t < 0.5 ? isDark : other.isDark,
      canvas: Color.lerp(canvas, other.canvas, t)!,
      surface: Color.lerp(surface, other.surface, t)!,
      surfaceElevated: Color.lerp(surfaceElevated, other.surfaceElevated, t)!,
      border: Color.lerp(border, other.border, t)!,
      ink: Color.lerp(ink, other.ink, t)!,
      inkMuted: Color.lerp(inkMuted, other.inkMuted, t)!,
      inkSubtle: Color.lerp(inkSubtle, other.inkSubtle, t)!,
      mintSurface: Color.lerp(mintSurface, other.mintSurface, t)!,
      mintAccent: Color.lerp(mintAccent, other.mintAccent, t)!,
      mintInk: Color.lerp(mintInk, other.mintInk, t)!,
      skySurface: Color.lerp(skySurface, other.skySurface, t)!,
      skyAccent: Color.lerp(skyAccent, other.skyAccent, t)!,
      skyInk: Color.lerp(skyInk, other.skyInk, t)!,
      pinkSurface: Color.lerp(pinkSurface, other.pinkSurface, t)!,
      pinkAccent: Color.lerp(pinkAccent, other.pinkAccent, t)!,
      pinkInk: Color.lerp(pinkInk, other.pinkInk, t)!,
      amberSurface: Color.lerp(amberSurface, other.amberSurface, t)!,
      amberAccent: Color.lerp(amberAccent, other.amberAccent, t)!,
      pillActiveBg: Color.lerp(pillActiveBg, other.pillActiveBg, t)!,
      pillActiveFg: Color.lerp(pillActiveFg, other.pillActiveFg, t)!,
      cardShadow: t < 0.5 ? cardShadow : other.cardShadow,
    );
  }
}
