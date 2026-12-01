import 'package:screen_brightness/screen_brightness.dart';

/// Manages automatic screen brightness boost for QR scanning reliability.
class BrightnessService {
  final ScreenBrightness _screenBrightness = ScreenBrightness();

  /// Boosts application brightness to 100% while QR code is visible.
  Future<void> boostForQr() async {
    try {
      await _screenBrightness.setApplicationScreenBrightness(1.0);
    } catch (_) {
      // Ignore on unsupported platforms (e.g., web or widget tests).
    }
  }

  /// Restores application brightness to system default.
  Future<void> restore() async {
    try {
      await _screenBrightness.resetApplicationScreenBrightness();
    } catch (_) {
      // Ignore on unsupported platforms.
    }
  }
}
