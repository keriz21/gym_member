import 'dart:ui';

import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gym_member/core/constants/app_constants.dart';
import 'package:gym_member/core/theme/app_colors.dart';
import 'package:gym_member/core/theme/app_typography.dart';
import 'package:gym_member/features/history/presentation/providers/history_provider.dart';
import 'package:gym_member/features/qr_access/presentation/providers/qr_access_provider.dart';
import 'package:gym_member/features/qr_access/presentation/widgets/check_in_success_sheet.dart';
import 'package:gym_member/services/brightness_service.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:qr_flutter/qr_flutter.dart';

/// Full-screen modal for Dynamic Anti-Screenshot QR & NFC Check-In.
class QrAccessScreen extends HookConsumerWidget {
  const QrAccessScreen({
    super.key,
    this.initialEntryMode = QrEntryMode.fitness,
  });

  final QrEntryMode initialEntryMode;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final qrState = ref.watch(qrAccessProvider);
    final notifier = ref.read(qrAccessProvider.notifier);
    final brightnessService = useMemoized(BrightnessService.new);

    final pulseController = useAnimationController(
      duration: const Duration(milliseconds: 1200),
    )..repeat(reverse: true);

    final shimmerController = useAnimationController(
      duration: AppConstants.shimmerDuration,
    )..repeat();

    // Sync initial entry mode & auto-brightness lifecycle.
    useEffect(() {
      Future.microtask(() {
        notifier.initializeMode(initialEntryMode);
        if (qrState.accessMethod == AccessMethod.qr) {
          brightnessService.boostForQr();
        }
      });
      return () {
        brightnessService.restore();
      };
    }, const []);

    useOnAppLifecycleStateChange((_, current) {
      if (current == AppLifecycleState.resumed) {
        notifier.syncOnResume();
        if (ref.read(qrAccessProvider).accessMethod == AccessMethod.qr) {
          brightnessService.boostForQr();
        }
      } else if (current == AppLifecycleState.paused ||
          current == AppLifecycleState.inactive) {
        brightnessService.restore();
      }
    });

    final isExpired = qrState.qrStatus == QrStatus.expired;

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppConstants.pageMargin,
            vertical: AppConstants.gutterLg,
          ),
          child: Column(
            children: [
              _TopBar(
                title: isExpired ? 'QR Access' : 'QR & NFC Access',
                onClose: () => Navigator.of(context).pop(),
              ),
              Expanded(
                child: Center(
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if (!isExpired) ...[
                          _EntryModeSwitcher(
                            entryMode: qrState.entryMode,
                            onChanged: notifier.setEntryMode,
                          ),
                          const SizedBox(height: AppConstants.gutterMd),
                          _AccessMethodToggle(
                            accessMethod: qrState.accessMethod,
                            onChanged: (method) {
                              notifier.setAccessMethod(method);
                              if (method == AccessMethod.qr) {
                                brightnessService.boostForQr();
                              } else {
                                brightnessService.restore();
                              }
                            },
                          ),
                          const SizedBox(height: AppConstants.gutterMd),
                        ],
                        if (qrState.accessMethod == AccessMethod.qr ||
                            isExpired) ...[
                          _LiveStatusBar(
                            isExpired: isExpired,
                            formattedClock: qrState.formattedClock,
                            pulseAnimation: pulseController,
                            shimmerAnimation: shimmerController,
                          ),
                          const SizedBox(height: AppConstants.gutterMd),
                          _QrQuietZoneCard(
                            qrPayload: qrState.qrPayload,
                            isExpired: isExpired,
                          ),
                          const SizedBox(height: AppConstants.gutterMd),
                          _CountdownIndicator(
                            isExpired: isExpired,
                            formattedCountdown: qrState.formattedCountdown,
                            progress: qrState.countdownProgress,
                          ),
                        ] else ...[
                          const _NfcTapPanel(),
                        ],
                        const SizedBox(height: AppConstants.gutterMd),
                        _AccessContextBadge(
                          label: isExpired
                              ? 'Open Gym & Class Entry'
                              : qrState.contextLabel,
                          isExpired: isExpired,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: AppConstants.gutterMd),
              _FooterAction(
                isExpired: isExpired,
                accessMethod: qrState.accessMethod,
                onRegenerate: notifier.regenerateCode,
                onSimulate: () => _handleSimulateCheckIn(
                  context,
                  ref,
                  qrState,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _handleSimulateCheckIn(
    BuildContext context,
    WidgetRef ref,
    QrAccessState qrState,
  ) async {
    HapticFeedback.mediumImpact();

    final hhMm =
        '${qrState.currentTime.hour.toString().padLeft(2, '0')}:'
        '${qrState.currentTime.minute.toString().padLeft(2, '0')}';

    final checkInTitle = qrState.entryMode == QrEntryMode.fitness
        ? 'Open Gym'
        : 'Pilates Reformer';
    ref.read(historyProvider.notifier).recordCheckIn(
      title: checkInTitle,
      time: hhMm,
    );

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: AppColors.surface.withValues(alpha: 0.75),
      builder: (sheetContext) {
        return CheckInSuccessSheet(
          entryMode: qrState.entryMode,
          checkInTime: hhMm,
          onDone: () {
            Navigator.of(sheetContext).pop();
            Navigator.of(context).pop();
          },
        );
      },
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar({
    required this.title,
    required this.onClose,
  });

  final String title;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Material(
          color: AppColors.surfaceContainer,
          shape: const CircleBorder(
            side: BorderSide(color: AppColors.outlineVariant),
          ),
          child: InkWell(
            onTap: onClose,
            customBorder: const CircleBorder(),
            child: const SizedBox(
              width: AppConstants.minTouchTarget,
              height: AppConstants.minTouchTarget,
              child: Icon(
                Icons.close,
                size: 20,
                color: AppColors.onSurface,
              ),
            ),
          ),
        ),
        Text(title, style: AppTypography.titleLg),
        const SizedBox(
          width: AppConstants.minTouchTarget,
          height: AppConstants.minTouchTarget,
        ),
      ],
    );
  }
}

class _EntryModeSwitcher extends StatelessWidget {
  const _EntryModeSwitcher({
    required this.entryMode,
    required this.onChanged,
  });

  final QrEntryMode entryMode;
  final ValueChanged<QrEntryMode> onChanged;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: _Constants.panelMaxWidth),
      child: Container(
        padding: const EdgeInsets.all(AppConstants.gutterXs),
        decoration: BoxDecoration(
          color: AppColors.surfaceContainer,
          borderRadius: BorderRadius.circular(AppConstants.radiusLg),
          border: Border.all(color: AppColors.outlineVariant),
        ),
        child: Row(
          children: [
            Expanded(
              child: _SegmentedOption(
                icon: Icons.fitness_center,
                label: 'Fitness',
                isSelected: entryMode == QrEntryMode.fitness,
                onTap: () => onChanged(QrEntryMode.fitness),
              ),
            ),
            const SizedBox(width: AppConstants.gutterXs),
            Expanded(
              child: _SegmentedOption(
                icon: Icons.self_improvement,
                label: 'Class',
                isSelected: entryMode == QrEntryMode.classMode,
                onTap: () => onChanged(QrEntryMode.classMode),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SegmentedOption extends StatelessWidget {
  const _SegmentedOption({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final fg = isSelected ? AppColors.onPrimary : AppColors.onSurfaceVariant;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: AppConstants.fastMotion,
        curve: Curves.easeOut,
        constraints: const BoxConstraints(minHeight: 36),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(AppConstants.radiusMd),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 16, color: fg),
            const SizedBox(width: AppConstants.gutterXs),
            Text(
              label,
              style: AppTypography.labelSm.copyWith(color: fg),
            ),
          ],
        ),
      ),
    );
  }
}

class _AccessMethodToggle extends StatelessWidget {
  const _AccessMethodToggle({
    required this.accessMethod,
    required this.onChanged,
  });

  final AccessMethod accessMethod;
  final ValueChanged<AccessMethod> onChanged;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: _Constants.panelMaxWidth),
      child: Row(
        children: [
          Expanded(
            child: _MethodPill(
              icon: Icons.qr_code_2,
              label: 'QR Code',
              isSelected: accessMethod == AccessMethod.qr,
              onTap: () => onChanged(AccessMethod.qr),
            ),
          ),
          const SizedBox(width: AppConstants.gutterSm),
          Expanded(
            child: _MethodPill(
              icon: Icons.contactless,
              label: 'NFC Tap',
              isSelected: accessMethod == AccessMethod.nfc,
              onTap: () => onChanged(AccessMethod.nfc),
            ),
          ),
        ],
      ),
    );
  }
}

class _MethodPill extends StatelessWidget {
  const _MethodPill({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final fg = isSelected ? AppColors.primary : AppColors.onSurfaceVariant;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: AppConstants.fastMotion,
        constraints: const BoxConstraints(minHeight: 36),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.surfaceContainerHigh
              : AppColors.surfaceContainer,
          borderRadius: BorderRadius.circular(AppConstants.radiusFull),
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.outlineVariant,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 16, color: fg),
            const SizedBox(width: AppConstants.gutterXs),
            Text(
              label,
              style: AppTypography.labelSm.copyWith(color: fg),
            ),
          ],
        ),
      ),
    );
  }
}

class _LiveStatusBar extends StatelessWidget {
  const _LiveStatusBar({
    required this.isExpired,
    required this.formattedClock,
    required this.pulseAnimation,
    required this.shimmerAnimation,
  });

  final bool isExpired;
  final String formattedClock;
  final Animation<double> pulseAnimation;
  final Animation<double> shimmerAnimation;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppConstants.gutterLg,
        vertical: AppConstants.gutterSm,
      ),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppConstants.radiusFull),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              if (isExpired)
                Container(
                  width: 10,
                  height: 10,
                  decoration: const BoxDecoration(
                    color: AppColors.error,
                    shape: BoxShape.circle,
                  ),
                )
              else
                AnimatedBuilder(
                  animation: pulseAnimation,
                  builder: (context, child) {
                    return Container(
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        color: AppColors.success.withValues(
                          alpha: 0.45 + (0.55 * pulseAnimation.value),
                        ),
                        shape: BoxShape.circle,
                      ),
                    );
                  },
                ),
              const SizedBox(width: AppConstants.gutterSm),
              Text(
                isExpired ? 'EXPIRED' : 'LIVE',
                style: AppTypography.labelSm.copyWith(
                  color: isExpired ? AppColors.error : AppColors.success,
                  letterSpacing: 0.8,
                ),
              ),
            ],
          ),
          Text(
            formattedClock,
            style: AppTypography.monoMd.copyWith(
              color: isExpired
                  ? AppColors.onSurfaceVariant
                  : AppColors.onSurface,
            ),
          ),
          if (isExpired)
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppConstants.gutterSm,
                vertical: AppConstants.gutterXs,
              ),
              decoration: BoxDecoration(
                color: AppColors.surfaceContainerHigh,
                borderRadius: BorderRadius.circular(AppConstants.radiusFull),
                border: Border.all(color: AppColors.outlineVariant),
              ),
              child: Text(
                'Locked',
                style: AppTypography.labelSm.copyWith(
                  color: AppColors.onSurfaceVariant,
                ),
              ),
            )
          else
            ClipRRect(
              borderRadius: BorderRadius.circular(AppConstants.radiusFull),
              child: AnimatedBuilder(
                animation: shimmerAnimation,
                builder: (context, child) {
                  return Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppConstants.gutterSm,
                      vertical: AppConstants.gutterXs,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceContainerHigh,
                      borderRadius: BorderRadius.circular(
                        AppConstants.radiusFull,
                      ),
                      border: Border.all(color: AppColors.outlineVariant),
                      gradient: LinearGradient(
                        begin: Alignment(-1.5 + (3.0 * shimmerAnimation.value), 0),
                        end: Alignment(-0.5 + (3.0 * shimmerAnimation.value), 0),
                        colors: [
                          AppColors.surfaceContainerHigh,
                          AppColors.primary.withValues(alpha: 0.14),
                          AppColors.surfaceContainerHigh,
                        ],
                      ),
                    ),
                    child: Text('Dynamic', style: AppTypography.labelSm),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}

class _QrQuietZoneCard extends StatelessWidget {
  const _QrQuietZoneCard({
    required this.qrPayload,
    required this.isExpired,
  });

  final String qrPayload;
  final bool isExpired;

  @override
  Widget build(BuildContext context) {
    final qrImage = QrImageView(
      data: qrPayload,
      version: QrVersions.auto,
      backgroundColor: AppColors.qrSurface,
      eyeStyle: const QrEyeStyle(
        eyeShape: QrEyeShape.square,
        color: AppColors.onQrSurface,
      ),
      dataModuleStyle: const QrDataModuleStyle(
        dataModuleShape: QrDataModuleShape.square,
        color: AppColors.onQrSurface,
      ),
    );

    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: _Constants.qrCardMaxWidth),
      child: AspectRatio(
        aspectRatio: 1,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(AppConstants.radiusXl),
          child: Stack(
            fit: StackFit.expand,
            children: [
              Container(
                color: AppColors.qrSurface,
                padding: const EdgeInsets.all(AppConstants.qrQuietZonePadding),
                child: isExpired
                    ? ImageFiltered(
                        imageFilter: ImageFilter.blur(sigmaX: 4, sigmaY: 4),
                        child: Opacity(opacity: 0.45, child: qrImage),
                      )
                    : qrImage,
              ),
              if (isExpired)
                Container(
                  color: AppColors.surface.withValues(alpha: 0.90),
                  padding: const EdgeInsets.all(AppConstants.gutterXl),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppConstants.gutterMd,
                          vertical: AppConstants.gutterXs,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.errorContainer,
                          borderRadius: BorderRadius.circular(
                            AppConstants.radiusFull,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.timer_off_outlined,
                              size: 16,
                              color: AppColors.onErrorContainer,
                            ),
                            const SizedBox(width: AppConstants.gutterXs),
                            Text(
                              'Code Expired',
                              style: AppTypography.labelMd.copyWith(
                                color: AppColors.onErrorContainer,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: AppConstants.gutterMd),
                      Text(
                        'For studio security, entry passes expire every '
                        '1 minute.',
                        style: AppTypography.bodySm.copyWith(
                          color: AppColors.onSurface,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _CountdownIndicator extends StatelessWidget {
  const _CountdownIndicator({
    required this.isExpired,
    required this.formattedCountdown,
    required this.progress,
  });

  final bool isExpired;
  final String formattedCountdown;
  final double progress;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: _Constants.qrCardMaxWidth),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Flexible(
                child: Text(
                  isExpired ? 'Pass timed out' : 'Code refreshes in',
                  style: AppTypography.bodySm,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: AppConstants.gutterSm),
              Text(
                formattedCountdown,
                style: AppTypography.monoMd.copyWith(
                  color: isExpired ? AppColors.error : AppColors.primary,
                ),
              ),
            ],
          ),
          const SizedBox(height: AppConstants.gutterSm),
          ClipRRect(
            borderRadius: BorderRadius.circular(AppConstants.radiusFull),
            child: LinearProgressIndicator(
              value: isExpired ? 0.0 : progress,
              minHeight: 6,
              backgroundColor: AppColors.surfaceContainerHigh,
              valueColor: AlwaysStoppedAnimation<Color>(
                isExpired ? AppColors.error : AppColors.primary,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _NfcTapPanel extends StatelessWidget {
  const _NfcTapPanel();

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(
        maxWidth: _Constants.qrCardMaxWidth,
        minHeight: _Constants.nfcPanelMinHeight,
      ),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(AppConstants.gutterXl),
        decoration: BoxDecoration(
          color: AppColors.surfaceContainer,
          borderRadius: BorderRadius.circular(AppConstants.radiusXl),
          border: Border.all(color: AppColors.outlineVariant),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 96,
              height: 96,
              decoration: BoxDecoration(
                color: AppColors.primaryContainer,
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.primary.withValues(alpha: 0.4),
                ),
              ),
              child: const Icon(
                Icons.contactless,
                size: 48,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: AppConstants.gutterLg),
            Text(
              'Ready for NFC Tap',
              style: AppTypography.headlineSm,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppConstants.gutterXs),
            Text(
              'Hold the top of your phone near the studio turnstile reader.',
              style: AppTypography.bodySm,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: AppConstants.gutterLg),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: AppConstants.gutterMd,
                vertical: AppConstants.gutterXs,
              ),
              decoration: BoxDecoration(
                color: AppColors.successContainer,
                borderRadius: BorderRadius.circular(AppConstants.radiusFull),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    decoration: const BoxDecoration(
                      color: AppColors.success,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: AppConstants.gutterXs),
                  Text(
                    'NFC Active',
                    style: AppTypography.labelSm.copyWith(
                      color: AppColors.onSuccessContainer,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AccessContextBadge extends StatelessWidget {
  const _AccessContextBadge({
    required this.label,
    required this.isExpired,
  });

  final String label;
  final bool isExpired;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppConstants.gutterLg,
        vertical: AppConstants.gutterSm,
      ),
      decoration: BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppConstants.radiusFull),
        border: Border.all(color: AppColors.outlineVariant),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: isExpired ? AppColors.outline : AppColors.primary,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: AppConstants.gutterSm),
          Text(
            label,
            style: AppTypography.labelMd.copyWith(
              fontSize: 14,
              color: isExpired
                  ? AppColors.onSurfaceVariant
                  : AppColors.onSurface,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ],
      ),
    );
  }
}

class _FooterAction extends StatelessWidget {
  const _FooterAction({
    required this.isExpired,
    required this.accessMethod,
    required this.onRegenerate,
    required this.onSimulate,
  });

  final bool isExpired;
  final AccessMethod accessMethod;
  final VoidCallback onRegenerate;
  final VoidCallback onSimulate;

  @override
  Widget build(BuildContext context) {
    if (isExpired) {
      return SizedBox(
        width: double.infinity,
        child: ElevatedButton.icon(
          onPressed: onRegenerate,
          style: ElevatedButton.styleFrom(
            minimumSize: const Size.fromHeight(56),
          ),
          icon: const Icon(Icons.refresh, size: 20),
          label: Text(
            'Generate New Code',
            style: AppTypography.labelMd.copyWith(
              fontSize: 14,
              color: AppColors.onPrimary,
            ),
          ),
        ),
      );
    }

    final isNfc = accessMethod == AccessMethod.nfc;
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton.icon(
        onPressed: onSimulate,
        style: OutlinedButton.styleFrom(
          backgroundColor: AppColors.surfaceContainer,
          foregroundColor: AppColors.onSurfaceVariant,
          side: const BorderSide(color: AppColors.outlineVariant),
          minimumSize: const Size.fromHeight(44),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppConstants.radiusMd),
          ),
        ),
        icon: Icon(
          isNfc ? Icons.contactless : Icons.qr_code_scanner,
          size: 18,
        ),
        label: Text(
          isNfc ? 'Simulate NFC Tap' : 'Simulate Scan',
          style: AppTypography.labelMd.copyWith(
            color: AppColors.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}

abstract final class _Constants {
  static const double panelMaxWidth = 300.0;
  static const double qrCardMaxWidth = 280.0;
  static const double nfcPanelMinHeight = 340.0;
}
