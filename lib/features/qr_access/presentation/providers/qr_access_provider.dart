import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gym_member/core/constants/app_constants.dart';
import 'package:gym_member/core/utils/totp_generator.dart';

/// Entry pass context on the QR & NFC Access screen.
enum QrEntryMode {
  fitness,
  classMode,
}

/// Access method toggle between QR Code and NFC Tap.
enum AccessMethod {
  qr,
  nfc,
}

/// Lifecycle state of the dynamic QR token.
enum QrStatus {
  active,
  expired,
}

/// Immutable state for QrAccessScreen.
class QrAccessState {
  const QrAccessState({
    required this.entryMode,
    required this.accessMethod,
    required this.qrStatus,
    required this.remainingSeconds,
    required this.currentTime,
    required this.totpToken,
    required this.qrPayload,
  });

  final QrEntryMode entryMode;
  final AccessMethod accessMethod;
  final QrStatus qrStatus;
  final int remainingSeconds;
  final DateTime currentTime;
  final String totpToken;
  final String qrPayload;

  String get contextLabel => entryMode == QrEntryMode.fitness
      ? 'Open Gym Entry • Free Access'
      : 'Pilates Reformer • 18:00 WIB';

  String get formattedClock {
    final h = currentTime.hour.toString().padLeft(2, '0');
    final m = currentTime.minute.toString().padLeft(2, '0');
    final s = currentTime.second.toString().padLeft(2, '0');
    return '$h:$m:$s';
  }

  String get formattedCountdown {
    final m = (remainingSeconds ~/ 60).toString().padLeft(2, '0');
    final s = (remainingSeconds % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  double get countdownProgress =>
      (remainingSeconds / AppConstants.totpPeriodSeconds).clamp(0.0, 1.0);

  QrAccessState copyWith({
    QrEntryMode? entryMode,
    AccessMethod? accessMethod,
    QrStatus? qrStatus,
    int? remainingSeconds,
    DateTime? currentTime,
    String? totpToken,
    String? qrPayload,
  }) {
    return QrAccessState(
      entryMode: entryMode ?? this.entryMode,
      accessMethod: accessMethod ?? this.accessMethod,
      qrStatus: qrStatus ?? this.qrStatus,
      remainingSeconds: remainingSeconds ?? this.remainingSeconds,
      currentTime: currentTime ?? this.currentTime,
      totpToken: totpToken ?? this.totpToken,
      qrPayload: qrPayload ?? this.qrPayload,
    );
  }
}

/// Manages TOTP generation, 180s countdown, and QR/NFC mode state.
class QrAccessNotifier extends Notifier<QrAccessState> {
  static const String _totpSecret = 'KINETIK_SENOPATI_RAKA_SECRET';

  Timer? _ticker;
  DateTime _expiresAt = DateTime.now();

  @override
  QrAccessState build() {
    ref.onDispose(() {
      _ticker?.cancel();
    });

    final now = DateTime.now();
    _expiresAt = now.add(
      const Duration(seconds: AppConstants.totpPeriodSeconds),
    );
    _startTicker();

    final token = TotpGenerator.generateToken(
      secret: _totpSecret,
      timestamp: now,
    );

    return QrAccessState(
      entryMode: QrEntryMode.fitness,
      accessMethod: AccessMethod.qr,
      qrStatus: QrStatus.active,
      remainingSeconds: AppConstants.totpPeriodSeconds,
      currentTime: now,
      totpToken: token,
      qrPayload: _buildPayload(token, QrEntryMode.fitness),
    );
  }

  void initializeMode(QrEntryMode mode) {
    setEntryMode(mode);
  }

  void setEntryMode(QrEntryMode mode) {
    if (state.entryMode == mode) return;
    state = state.copyWith(
      entryMode: mode,
      qrPayload: _buildPayload(state.totpToken, mode),
    );
  }

  void setAccessMethod(AccessMethod method) {
    if (state.accessMethod == method) return;
    state = state.copyWith(accessMethod: method);
  }

  void regenerateCode() {
    final now = DateTime.now();
    _expiresAt = now.add(
      const Duration(seconds: AppConstants.totpPeriodSeconds),
    );
    final token = TotpGenerator.generateToken(
      secret: _totpSecret,
      timestamp: now,
    );

    state = state.copyWith(
      qrStatus: QrStatus.active,
      remainingSeconds: AppConstants.totpPeriodSeconds,
      currentTime: now,
      totpToken: token,
      qrPayload: _buildPayload(token, state.entryMode),
    );
  }

  /// Syncs countdown when app resumes from background.
  void syncOnResume() {
    _onTick();
  }

  void _startTicker() {
    _ticker?.cancel();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) => _onTick());
  }

  void _onTick() {
    final now = DateTime.now();
    final diff = _expiresAt.difference(now).inSeconds;

    if (diff <= 0) {
      state = state.copyWith(
        qrStatus: QrStatus.expired,
        remainingSeconds: 0,
        currentTime: now,
      );
    } else {
      state = state.copyWith(
        remainingSeconds: diff,
        currentTime: now,
      );
    }
  }

  String _buildPayload(String token, QrEntryMode mode) {
    // Temporary dummy QR payload for demo/testing.
    return 'https://www.youtube.com/watch?v=dQw4w9WgXcQ&list=RDdQw4w9WgXcQ&start_radio=1';
  }
}

final qrAccessProvider =
    NotifierProvider.autoDispose<QrAccessNotifier, QrAccessState>(
      QrAccessNotifier.new,
    );
