import 'package:flutter/material.dart';

import 'app_design_style.dart';
import 'firmex_colors.dart';

class AppPalette {
  final Color primary;
  final Color onPrimary;
  final Color secondary;
  final Color background;
  final Color surface;
  final Color elevatedSurface;
  final Color textPrimary;
  final Color textSecondary;
  final Color border;
  final Color success;
  final Color error;
  final Color warning;
  final Color info;

  const AppPalette({
    required this.primary,
    required this.onPrimary,
    required this.secondary,
    required this.background,
    required this.surface,
    required this.elevatedSurface,
    required this.textPrimary,
    required this.textSecondary,
    required this.border,
    required this.success,
    required this.error,
    required this.warning,
    required this.info,
  });

  LinearGradient get primaryGradient => LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [primary, secondary],
  );

  static AppPalette resolve(AppDesignStyle style, Brightness brightness) {
    final dark = brightness == Brightness.dark;

    switch (style) {
      case AppDesignStyle.luxury:
        return dark ? luxuryDark : luxuryLight;

      case AppDesignStyle.minimal:
        return dark ? minimalDark : minimalLight;

      case AppDesignStyle.modern:
        return dark ? modernDark : modernLight;
    }
  }

  // FIRMEX — LIGHT

  static const luxuryLight = AppPalette(
    primary: FirmexColors.midnight,
    onPrimary: FirmexColors.white,
    secondary: FirmexColors.bronze,
    background: FirmexColors.ivory,
    surface: FirmexColors.white,
    elevatedSurface: Color(0xFFF0ECE3),
    textPrimary: FirmexColors.charcoal,
    textSecondary: Color(0xFF535C67),
    border: Color(0xFFDCD8CC),
    success: Color(0xFF047857),
    error: Color(0xFFDC2626),
    warning: Color(0xFFB45309),
    info: Color(0xFF2563EB),
  );

  // FIRMEX — DARK

  static const luxuryDark = AppPalette(
    primary: FirmexColors.champagne,
    onPrimary: FirmexColors.charcoal,
    secondary: FirmexColors.rose,
    background: Color(0xFF0D1420),
    surface: FirmexColors.charcoal,
    elevatedSurface: FirmexColors.midnight,
    textPrimary: FirmexColors.ivory,
    textSecondary: FirmexColors.mutedOnMidnight,
    border: Color(0xFF334052),
    success: Color(0xFF6EE7B7),
    error: Color(0xFFFDA4AF),
    warning: Color(0xFFFCD34D),
    info: Color(0xFF93C5FD),
  );

  // APPLE-STYLE MINIMAL — LIGHT

  static const minimalLight = AppPalette(
    primary: Color(0xFF151515),
    onPrimary: Colors.white,
    secondary: Color(0xFF52525B),
    background: Color(0xFFF5F5F7),
    surface: Color(0xFFFFFFFF),
    elevatedSurface: Color(0xFFEDEDF0),
    textPrimary: Color(0xFF101010),
    textSecondary: Color(0xFF62626B),
    border: Color(0xFFE0E0E5),
    success: Color(0xFF16803C),
    error: Color(0xFFD32F2F),
    warning: Color(0xFFB45309),
    info: Color(0xFF2563EB),
  );

  // APPLE-STYLE MINIMAL — DARK

  static const minimalDark = AppPalette(
    primary: Color(0xFFF5F5F7),
    onPrimary: Color(0xFF101010),
    secondary: Color(0xFFA1A1AA),
    background: Color(0xFF000000),
    surface: Color(0xFF1C1C1E),
    elevatedSurface: Color(0xFF2C2C2E),
    textPrimary: Color(0xFFF5F5F7),
    textSecondary: Color(0xFFA1A1AA),
    border: Color(0xFF38383A),
    success: Color(0xFF4ADE80),
    error: Color(0xFFFF6961),
    warning: Color(0xFFFCD34D),
    info: Color(0xFF60A5FA),
  );

  // MODERN BUSINESS PRO — LIGHT

  static const modernLight = AppPalette(
    primary: Color(0xFF4338CA),
    onPrimary: Colors.white,
    secondary: Color(0xFF8B5CF6),
    background: Color(0xFFEDF1FA),
    surface: Color(0xFFFFFFFF),
    elevatedSurface: Color(0xFFE0E7FF),
    textPrimary: Color(0xFF172554),
    textSecondary: Color(0xFF64748B),
    border: Color(0xFFDCE3F0),
    success: Color(0xFF047857),
    error: Color(0xFFDC2626),
    warning: Color(0xFFB45309),
    info: Color(0xFF2563EB),
  );

  // MODERN BUSINESS PRO — DARK

  static const modernDark = AppPalette(
    primary: Color(0xFF818CF8),
    onPrimary: Color(0xFF111827),
    secondary: Color(0xFFA78BFA),
    background: Color(0xFF0F172A),
    surface: Color(0xFF1E293B),
    elevatedSurface: Color(0xFF28364D),
    textPrimary: Color(0xFFF8FAFC),
    textSecondary: Color(0xFF94A3B8),
    border: Color(0xFF334155),
    success: Color(0xFF34D399),
    error: Color(0xFFFCA5A5),
    warning: Color(0xFFFBBF24),
    info: Color(0xFF60A5FA),
  );
}
