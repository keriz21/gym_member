import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:gym_member/core/constants/app_constants.dart';

/// Offline RFC 6238 TOTP generator (HMAC-SHA1, 180s period, 6 digits).
abstract final class TotpGenerator {
  /// Generates a 6-digit TOTP token for [secret] at [timestamp].
  static String generateToken({
    required String secret,
    DateTime? timestamp,
    int periodSeconds = AppConstants.totpPeriodSeconds,
    int digits = AppConstants.totpDigits,
  }) {
    final now = timestamp ?? DateTime.now();
    final counter = now.millisecondsSinceEpoch ~/ 1000 ~/ periodSeconds;

    final keyBytes = utf8.encode(secret);
    final counterBytes = Uint8List(8);
    var value = counter;
    for (var i = 7; i >= 0; i--) {
      counterBytes[i] = value & 0xff;
      value >>= 8;
    }

    final hmac = Hmac(sha1, keyBytes);
    final hash = hmac.convert(counterBytes).bytes;

    final offset = hash.last & 0x0f;
    final binary =
        ((hash[offset] & 0x7f) << 24) |
        ((hash[offset + 1] & 0xff) << 16) |
        ((hash[offset + 2] & 0xff) << 8) |
        (hash[offset + 3] & 0xff);

    final otp = binary % pow(10, digits).toInt();
    return otp.toString().padLeft(digits, '0');
  }

  /// Builds the compact QR payload defined in TDD.md.
  static String buildQrPayload({
    required String memberId,
    required String token,
    required String mode,
    String targetId = 'OPEN',
  }) {
    return 'GYM|$memberId|$token|$mode|$targetId';
  }
}
