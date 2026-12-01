import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

/// Typography tokens from DESIGN.md / DESIGN_LIGHT.md for Kinetik Studio.
/// Colors are left unset so widgets inherit the active ThemeData ColorScheme.
abstract final class AppTypography {
  static TextStyle get headlineLg => GoogleFonts.wixMadeforDisplay(
    fontSize: 28,
    fontWeight: FontWeight.w700,
    height: 34 / 28,
    letterSpacing: -0.3,
  );

  static TextStyle get headlineMd => GoogleFonts.wixMadeforDisplay(
    fontSize: 22,
    fontWeight: FontWeight.w600,
    height: 28 / 22,
    letterSpacing: -0.2,
  );

  static TextStyle get headlineSm => GoogleFonts.wixMadeforDisplay(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    height: 24 / 18,
    letterSpacing: -0.1,
  );

  static TextStyle get titleLg => GoogleFonts.instrumentSans(
    fontSize: 18,
    fontWeight: FontWeight.w600,
    height: 24 / 18,
    letterSpacing: 0,
  );

  static TextStyle get titleMd => GoogleFonts.instrumentSans(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    height: 22 / 16,
    letterSpacing: 0,
  );

  static TextStyle get titleSm => GoogleFonts.instrumentSans(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    height: 20 / 14,
    letterSpacing: 0,
  );

  static TextStyle get bodyMd => GoogleFonts.instrumentSans(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    height: 20 / 14,
    letterSpacing: 0,
  );

  static TextStyle get bodySm => GoogleFonts.instrumentSans(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    height: 16 / 12,
    letterSpacing: 0,
  );

  static TextStyle get labelMd => GoogleFonts.instrumentSans(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    height: 16 / 12,
    letterSpacing: 0.2,
  );

  static TextStyle get labelSm => GoogleFonts.instrumentSans(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    height: 16 / 12,
    letterSpacing: 0.3,
  );

  static TextStyle get monoLg => GoogleFonts.splineSansMono(
    fontSize: 28,
    fontWeight: FontWeight.w600,
    height: 34 / 28,
    letterSpacing: -0.5,
    fontFeatures: const [FontFeature.tabularFigures()],
  );

  static TextStyle get monoMd => GoogleFonts.splineSansMono(
    fontSize: 16,
    fontWeight: FontWeight.w600,
    height: 22 / 16,
    letterSpacing: 0,
    fontFeatures: const [FontFeature.tabularFigures()],
  );

  static TextStyle get monoSm => GoogleFonts.splineSansMono(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    height: 16 / 12,
    letterSpacing: 0.2,
    fontFeatures: const [FontFeature.tabularFigures()],
  );
}
