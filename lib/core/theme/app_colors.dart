import 'package:material_ui/material_ui.dart';

/// Color tokens for Kinetik Studio — Dark Boutique Fitness.
abstract final class AppColors {
  // Primary Accent
  static const Color primary = Color(0xFFC8FF3D);
  static const Color onPrimary = Color(0xFF0D0E11);
  static const Color primaryContainer = Color(0xFF263500);
  static const Color onPrimaryContainer = Color(0xFFD8FF7E);

  // Surfaces & Backgrounds
  static const Color surface = Color(0xFF0D0E11);
  static const Color surfaceContainerLow = Color(0xFF121418);
  static const Color surfaceContainer = Color(0xFF16181D);
  static const Color surfaceContainerHigh = Color(0xFF1D2027);

  // Typography & Borders
  static const Color onSurface = Color(0xFFF5F6F8);
  static const Color onSurfaceVariant = Color(0xFF9499A6);
  static const Color outline = Color(0xFF464A57);
  static const Color outlineVariant = Color(0xFF262932);

  // QR Quiet Zone (Always Pure White)
  static const Color qrSurface = Color(0xFFFFFFFF);
  static const Color onQrSurface = Color(0xFF0D0E11);

  // Semantic States
  static const Color success = Color(0xFF22C55E);
  static const Color onSuccess = Color(0xFF002109);
  static const Color successContainer = Color(0xFF003915);
  static const Color onSuccessContainer = Color(0xFF6BFF8F);

  static const Color warning = Color(0xFFF59E0B);
  static const Color onWarning = Color(0xFF2A1700);
  static const Color warningContainer = Color(0xFF472A00);
  static const Color onWarningContainer = Color(0xFFFFB95F);

  static const Color error = Color(0xFFEF4444);
  static const Color onError = Color(0xFF1C1C1C);
  static const Color errorContainer = Color(0xFF68000A);
  static const Color onErrorContainer = Color(0xFFFFB3AD);
}
