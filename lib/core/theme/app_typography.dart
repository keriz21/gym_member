import 'package:google_fonts/google_fonts.dart';
import 'package:gym_member/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// Typography tokens from DESIGN.md for Kinetik Studio.
abstract final class AppTypography {
  static TextStyle get headlineLg => GoogleFonts.wixMadeforDisplay(
    fontSize: 28,
    fontWeight: FontWeight.w700,
    height: 34 / 28,
    letterSpacing: -0.3,
    color: AppColors.onSurface,
  );

  static TextStyle get headlineMd => GoogleFonts.wixMadeforDisplay(
    fontSize: 22,
    fontWeight: FontWeight.w600,
    height: 28 / 22,
    letterSpacing: -0.2,
    color: AppColors.onSurface,
  );

  static TextStyle get headlineSm => GoogleFonts.wixMadeforDisplay(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    height: 24 / 18,
    letterSpacing: -0.1,
    color: AppColors.onSurface,
  );

  static TextStyle get titleLg => GoogleFonts.instrumentSans(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    height: 24 / 18,
    letterSpacing: 0,
    color: AppColors.onSurface,
  );

  static TextStyle get titleMd => GoogleFonts.instrumentSans(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    height: 22 / 16,
    letterSpacing: 0,
    color: AppColors.onSurface,
  );

  static TextStyle get titleSm => GoogleFonts.instrumentSans(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 20 / 14,
    letterSpacing: 0,
    color: AppColors.onSurface,
  );

  static TextStyle get bodyMd => GoogleFonts.instrumentSans(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 20 / 14,
    letterSpacing: 0,
    color: AppColors.onSurface,
  );

  static TextStyle get bodySm => GoogleFonts.instrumentSans(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    height: 16 / 12,
    letterSpacing: 0,
    color: AppColors.onSurfaceVariant,
  );

  static TextStyle get labelMd => GoogleFonts.instrumentSans(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    height: 16 / 12,
    letterSpacing: 0.2,
    color: AppColors.onSurface,
  );

  static TextStyle get labelSm => GoogleFonts.instrumentSans(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    height: 16 / 12,
    letterSpacing: 0.3,
    color: AppColors.onSurface,
  );

  static TextStyle get monoLg => GoogleFonts.splineSansMono(
    fontSize: 28,
    fontWeight: FontWeight.w600,
    height: 34 / 28,
    letterSpacing: -0.5,
    color: AppColors.onSurface,
    fontFeatures: const [FontFeature.tabularFigures()],
  );

  static TextStyle get monoMd => GoogleFonts.splineSansMono(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    height: 22 / 16,
    letterSpacing: 0,
    color: AppColors.onSurface,
    fontFeatures: const [FontFeature.tabularFigures()],
  );

  static TextStyle get monoSm => GoogleFonts.splineSansMono(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    height: 16 / 12,
    letterSpacing: 0.2,
    color: AppColors.primary,
    fontFeatures: const [FontFeature.tabularFigures()],
  );
}
