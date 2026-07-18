import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

/// Typographic scale. Font: Plus Jakarta Sans.
class AppTextStyles {
  AppTextStyles._();

  static TextStyle _base(
    double size,
    FontWeight weight, {
    Color color = AppColors.textPrimary,
    double? height,
    double? letterSpacing,
    FontStyle? fontStyle,
  }) {
    return GoogleFonts.plusJakartaSans(
      fontSize: size,
      fontWeight: weight,
      color: color,
      height: height,
      letterSpacing: letterSpacing,
      fontStyle: fontStyle,
    );
  }

  // Names / titles
  static TextStyle displayName =
      _base(28, FontWeight.w800, color: AppColors.textOnPhoto);
  static TextStyle pageTitle = _base(26, FontWeight.w800);
  static TextStyle screenTitle = _base(22, FontWeight.w700);
  static TextStyle cardTitle = _base(20, FontWeight.w800);

  // Body
  static TextStyle body = _base(14.5, FontWeight.w500, height: 1.45);
  static TextStyle paragraph = _base(15, FontWeight.w600, height: 1.5);

  // Tiles
  static TextStyle tileValue = _base(14, FontWeight.w700);
  static TextStyle tileLabel =
      _base(14, FontWeight.w500, color: AppColors.textPrimary.withValues(alpha: 0.8));
  static TextStyle tileSub =
      _base(11.5, FontWeight.w400, color: AppColors.textSecondary);

  // Labels / chips
  static TextStyle sectionLabel = _base(
    11,
    FontWeight.w700,
    color: AppColors.sectionLabel,
    letterSpacing: 1.2,
  );
  static TextStyle chip = _base(12.5, FontWeight.w600);
  static TextStyle navLabel = _base(11, FontWeight.w600);
  static TextStyle caption =
      _base(11, FontWeight.w400, color: AppColors.textSecondary);
}
