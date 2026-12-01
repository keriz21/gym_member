import 'package:gym_member/core/constants/app_constants.dart';
import 'package:gym_member/core/theme/app_colors.dart';
import 'package:gym_member/core/theme/app_typography.dart';
import 'package:gym_member/features/qr_access/presentation/providers/qr_access_provider.dart';
import 'package:material_ui/material_ui.dart';

/// Celebratory bottom sheet shown after a simulated QR scan or NFC tap.
class CheckInSuccessSheet extends StatelessWidget {
  const CheckInSuccessSheet({
    super.key,
    required this.entryMode,
    required this.checkInTime,
    required this.onDone,
  });

  final QrEntryMode entryMode;
  final String checkInTime;
  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    final isFitness = entryMode == QrEntryMode.fitness;
    final subtitle = isFitness
        ? 'Open Gym & Studio Entry • $checkInTime'
        : 'Pilates Reformer • 18:00 WIB';
    final passLabel = isFitness ? 'All-Access Pass' : '10-Class Studio Pack';
    final passStatus = isFitness ? 'Verified Entry' : '5 of 10 sessions left';

    return Container(
      decoration: const BoxDecoration(
        color: AppColors.surfaceContainer,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppConstants.radiusXl),
        ),
        border: Border(
          top: BorderSide(color: AppColors.outlineVariant),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(
            AppConstants.pageMargin,
            AppConstants.gutterLg,
            AppConstants.pageMargin,
            AppConstants.gutterXl,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.outline,
                  borderRadius: BorderRadius.circular(AppConstants.radiusFull),
                ),
              ),
              const SizedBox(height: AppConstants.gutterXl),
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: AppColors.successContainer,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppColors.success.withValues(alpha: 0.4),
                  ),
                ),
                child: const Icon(
                  Icons.check_circle,
                  size: 44,
                  color: AppColors.success,
                ),
              ),
              const SizedBox(height: AppConstants.gutterXl),
              Text('Access Granted', style: AppTypography.headlineLg),
              const SizedBox(height: AppConstants.gutterSm),
              Text(
                subtitle,
                style: AppTypography.titleMd.copyWith(
                  color: AppColors.onSurfaceVariant,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppConstants.gutterXl),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(AppConstants.gutterLg),
                decoration: BoxDecoration(
                  color: AppColors.surfaceContainerHigh,
                  borderRadius: BorderRadius.circular(AppConstants.radiusLg),
                  border: Border.all(color: AppColors.outlineVariant),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(
                          isFitness
                              ? Icons.fitness_center
                              : Icons.self_improvement,
                          size: 20,
                          color: AppColors.primary,
                        ),
                        const SizedBox(width: AppConstants.gutterSm),
                        Text(
                          passLabel,
                          style: AppTypography.bodyMd.copyWith(
                            color: AppColors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                    Text(passStatus, style: AppTypography.monoSm),
                  ],
                ),
              ),
              const SizedBox(height: AppConstants.gutterXl),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: onDone,
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size.fromHeight(56),
                  ),
                  child: Text(
                    'Done',
                    style: AppTypography.labelMd.copyWith(
                      fontSize: 14,
                      color: AppColors.onPrimary,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
