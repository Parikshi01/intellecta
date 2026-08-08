import 'package:flutter/material.dart';

/// Intellecta color system.
/// Dark-mode-first, low-saturation, research-grade palette.
/// Every color used in the app should come from this file — no inline hex.
class AppColors {
  AppColors._();

  // ---- Base surfaces ----
  static const Color background = Color(0xFF0D1117);
  static const Color surface = Color(0xFF161B22);
  static const Color card = Color(0xFF1F2937);
  static const Color cardElevated = Color(0xFF232C3D);
  static const Color divider = Color(0xFF2A3240);
  static const Color border = Color(0xFF2D3648);

  // ---- Brand / accent ----
  static const Color accent = Color(0xFF3B82F6);
  static const Color accentSoft = Color(0xFF60A5FA);
  static const Color accentDeep = Color(0xFF2563EB);

  // ---- Semantic ----
  static const Color success = Color(0xFF10B981);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFEF4444);

  // ---- Text ----
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFF9CA3AF);
  static const Color textTertiary = Color(0xFF6B7280);
  static const Color textDisabled = Color(0xFF4B5563);

  // ---- Gradients ----
  static const List<Color> heroGradient = [
    Color(0xFF3B82F6),
    Color(0xFF8B5CF6),
  ];

  static const List<Color> auroraGradient = [
    Color(0xFF1D4ED8),
    Color(0xFF7C3AED),
    Color(0xFF0EA5E9),
  ];

  static const List<Color> subtleSurfaceGradient = [
    Color(0xFF161B22),
    Color(0xFF0D1117),
  ];

  static const List<Color> glassGradient = [
    Color(0x1AFFFFFF),
    Color(0x05FFFFFF),
  ];

  // ---- Category accent tints (interests / communities) ----
  static const Map<String, Color> fieldColors = {
    'AI': Color(0xFF3B82F6),
    'Physics': Color(0xFF8B5CF6),
    'Chemistry': Color(0xFF10B981),
    'Medicine': Color(0xFFEF4444),
    'Biology': Color(0xFF22C55E),
    'Computer Science': Color(0xFF06B6D4),
    'Economics': Color(0xFFF59E0B),
    'Mathematics': Color(0xFFEC4899),
    'Astronomy': Color(0xFF6366F1),
    'Engineering': Color(0xFFF97316),
    'Quantum': Color(0xFFA855F7),
    'Robotics': Color(0xFF14B8A6),
    'Space': Color(0xFF0EA5E9),
  };

  static Color fieldColor(String field) =>
      fieldColors[field] ?? accent;

  // ---- Overlays ----
  static Color scrim(double opacity) => Colors.black.withOpacity(opacity);
  static Color glass(double opacity) => Colors.white.withOpacity(opacity);
}
