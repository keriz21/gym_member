import 'package:material_ui/material_ui.dart';

/// Spacing, radius, and motion constants from DESIGN.md.
abstract final class AppConstants {
  // App Info
  static const String appName = 'Kinetik Studio';
  static const String defaultBranch = 'Kinetik Senopati';

  // TOTP QR Configuration
  static const int totpPeriodSeconds = 180;
  static const int totpDigits = 6;
  static const double qrQuietZonePadding = 24.0;

  // Spacing
  static const double gutterXs = 4.0;
  static const double gutterSm = 8.0;
  static const double gutterMd = 12.0;
  static const double gutterLg = 16.0;
  static const double gutterXl = 24.0;
  static const double sectionSpacing = 32.0;
  static const double pageMargin = 20.0;
  static const double minTouchTarget = 44.0;

  // Border Radius
  static const double radiusSm = 6.0;
  static const double radiusDefault = 10.0;
  static const double radiusMd = 12.0;
  static const double radiusLg = 16.0;
  static const double radiusXl = 24.0;
  static const double radiusFull = 9999.0;

  // Motion Durations
  static const Duration fastMotion = Duration(milliseconds: 120);
  static const Duration modalEnterMotion = Duration(milliseconds: 240);
  static const Duration modalExitMotion = Duration(milliseconds: 160);
  static const Duration shimmerDuration = Duration(milliseconds: 2400);

  // Curves
  static const Curve modalEnterCurve = Cubic(0.2, 0.0, 0.0, 1.0);
}
