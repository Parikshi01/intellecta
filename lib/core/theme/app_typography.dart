import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

/// Typography system built on Inter (SF Pro Display-inspired proportions).
/// All text styles route through here so type stays consistent app-wide.
class AppTypography {
  AppTypography._();

  static TextStyle _base({
    required double size,
    required FontWeight weight,
    double? height,
    double? letterSpacing,
    Color color = AppColors.textPrimary,
  }) {
    return GoogleFonts.inter(
      fontSize: size,
      fontWeight: weight,
      height: height,
      letterSpacing: letterSpacing,
      color: color,
    );
  }

  // Display — splash, hero, onboarding headlines
  static TextStyle displayLarge = _base(
    size: 40,
    weight: FontWeight.w800,
    height: 1.1,
    letterSpacing: -0.8,
  );

  static TextStyle displayMedium = _base(
    size: 32,
    weight: FontWeight.w800,
    height: 1.15,
    letterSpacing: -0.6,
  );

  // Headings
  static TextStyle h1 = _base(
    size: 28,
    weight: FontWeight.w700,
    height: 1.2,
    letterSpacing: -0.4,
  );

  static TextStyle h2 = _base(
    size: 22,
    weight: FontWeight.w700,
    height: 1.25,
    letterSpacing: -0.3,
  );

  static TextStyle h3 = _base(
    size: 18,
    weight: FontWeight.w600,
    height: 1.3,
    letterSpacing: -0.2,
  );

  // Body
  static TextStyle bodyLarge = _base(
    size: 16,
    weight: FontWeight.w400,
    height: 1.5,
  );

  static TextStyle bodyMedium = _base(
    size: 14,
    weight: FontWeight.w400,
    height: 1.5,
    color: AppColors.textSecondary,
  );

  static TextStyle bodySmall = _base(
    size: 12,
    weight: FontWeight.w400,
    height: 1.4,
    color: AppColors.textSecondary,
  );

  // Labels / UI
  static TextStyle labelLarge = _base(
    size: 15,
    weight: FontWeight.w600,
    letterSpacing: 0.1,
  );

  static TextStyle labelMedium = _base(
    size: 13,
    weight: FontWeight.w600,
    letterSpacing: 0.1,
    color: AppColors.textSecondary,
  );

  static TextStyle labelSmall = _base(
    size: 11,
    weight: FontWeight.w600,
    letterSpacing: 0.4,
    color: AppColors.textTertiary,
  );

  // Mono-ish data label (citations, counters) — Inter tabular figures
  static TextStyle dataLabel = _base(
    size: 13,
    weight: FontWeight.w500,
    color: AppColors.textSecondary,
  ).copyWith(fontFeatures: const [FontFeature.tabularFigures()]);

  static TextStyle button = _base(
    size: 15,
    weight: FontWeight.w600,
    letterSpacing: 0.1,
  );

  static TextStyle caption = _base(
    size: 11,
    weight: FontWeight.w500,
    color: AppColors.textTertiary,
    letterSpacing: 0.2,
  );
}
