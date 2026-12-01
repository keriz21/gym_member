import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gym_member/core/constants/app_constants.dart';
import 'package:gym_member/core/extensions/theme_extensions.dart';
import 'package:gym_member/core/theme/app_typography.dart';
import 'package:gym_member/features/classes/presentation/providers/classes_provider.dart';
import 'package:gym_member/features/fitness/domain/fitness_models.dart';
import 'package:gym_member/features/fitness/presentation/providers/fitness_provider.dart';
import 'package:gym_member/features/home/presentation/providers/home_provider.dart';
import 'package:gym_member/features/profile/presentation/screens/profile_screen.dart';
import 'package:gym_member/features/qr_access/presentation/providers/qr_access_provider.dart';
import 'package:gym_member/features/qr_access/presentation/screens/qr_access_screen.dart';
import 'package:material_ui/material_ui.dart';

/// Home screen with dual-mode switcher (Class & Fitness / Open Gym).
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final activeMode = ref.watch(homeModeProvider);
    final remainingQuota = ref.watch(
      classesProvider.select((s) => s.remainingQuota),
    );

    return Column(
      children: [
        _TopGreetingHeader(
          onProfileTap: () {
            Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const ProfileScreen(),
              ),
            );
          },
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: AppConstants.pageMargin,
              vertical: AppConstants.gutterXl,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _GymModeSwitcher(
                  activeMode: activeMode,
                  onModeChanged: (mode) {
                    ref.read(homeModeProvider.notifier).setMode(mode);
                  },
                ),
                const SizedBox(height: AppConstants.gutterXl),
                AnimatedSwitcher(
                  duration: AppConstants.fastMotion,
                  switchInCurve: Curves.easeOut,
                  switchOutCurve: Curves.easeIn,
                  child: activeMode == GymMode.classMode
                      ? _ClassModePanel(
                          key: const ValueKey('class-panel'),
                          remainingQuota: remainingQuota,
                          onViewScheduleTap: () {
                            ref
                                .read(selectedNavIndexProvider.notifier)
                                .select(1);
                          },
                          onTodayClassTap: () {
                            _openQrAccess(context, QrEntryMode.classMode);
                          },
                        )
                      : _FitnessModePanel(
                          key: const ValueKey('fitness-panel'),
                          onExploreTap: () {
                            ref
                                .read(fitnessProvider.notifier)
                                .setSubTab(FitnessSubTab.explore);
                            ref
                                .read(selectedNavIndexProvider.notifier)
                                .select(3);
                          },
                          onEquipmentTap: () {
                            ref
                                .read(fitnessProvider.notifier)
                                .setSubTab(FitnessSubTab.equipment);
                            ref
                                .read(selectedNavIndexProvider.notifier)
                                .select(3);
                          },
                        ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  void _openQrAccess(BuildContext context, QrEntryMode mode) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        fullscreenDialog: true,
        builder: (_) => QrAccessScreen(initialEntryMode: mode),
      ),
    );
  }
}

class _TopGreetingHeader extends StatelessWidget {
  const _TopGreetingHeader({required this.onProfileTap});

  final VoidCallback onProfileTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Container(
      decoration: BoxDecoration(
        color: colors.surface,
        border: Border(
          bottom: BorderSide(color: colors.outlineVariant),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppConstants.pageMargin,
            vertical: AppConstants.gutterLg,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              InkWell(
                onTap: onProfileTap,
                borderRadius: BorderRadius.circular(AppConstants.radiusMd),
                child: Row(
                  children: [
                    Container(
                      width: _Constants.avatarSize,
                      height: _Constants.avatarSize,
                      decoration: BoxDecoration(
                        color: colors.surfaceContainerHigh,
                        shape: BoxShape.circle,
                        border: Border.all(color: colors.outlineVariant),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        'R',
                        style: AppTypography.titleMd.copyWith(
                          color: colors.primary,
                        ),
                      ),
                    ),
                    const SizedBox(width: AppConstants.gutterMd),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Hi, Raka',
                          style: AppTypography.headlineSm.copyWith(
                            color: colors.onSurface,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          AppConstants.defaultBranch,
                          style: AppTypography.bodySm.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              _StatusBadge(
                label: 'Active',
                dotColor: context.successColor,
                backgroundColor: context.successContainerColor,
                textColor: context.onSuccessContainerColor,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GymModeSwitcher extends StatelessWidget {
  const _GymModeSwitcher({
    required this.activeMode,
    required this.onModeChanged,
  });

  final GymMode activeMode;
  final ValueChanged<GymMode> onModeChanged;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Container(
      padding: const EdgeInsets.all(AppConstants.gutterXs),
      decoration: BoxDecoration(
        color: colors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppConstants.radiusLg),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Row(
        children: [
          Expanded(
            child: _ModeTabButton(
              icon: Icons.self_improvement,
              label: 'Class',
              isSelected: activeMode == GymMode.classMode,
              onTap: () => onModeChanged(GymMode.classMode),
            ),
          ),
          const SizedBox(width: AppConstants.gutterXs),
          Expanded(
            child: _ModeTabButton(
              icon: Icons.fitness_center,
              label: 'Fitness',
              isSelected: activeMode == GymMode.fitnessMode,
              onTap: () => onModeChanged(GymMode.fitnessMode),
            ),
          ),
        ],
      ),
    );
  }
}

class _ModeTabButton extends StatelessWidget {
  const _ModeTabButton({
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
    final colors = context.colors;
    final textColor = isSelected ? colors.onPrimary : colors.onSurfaceVariant;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: AppConstants.fastMotion,
        curve: Curves.easeOut,
        constraints: const BoxConstraints(minHeight: 40),
        decoration: BoxDecoration(
          color: isSelected ? colors.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(AppConstants.radiusMd),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 18, color: textColor),
            const SizedBox(width: AppConstants.gutterXs),
            Text(
              label,
              style: AppTypography.labelMd.copyWith(color: textColor),
            ),
          ],
        ),
      ),
    );
  }
}

class _ClassModePanel extends StatelessWidget {
  const _ClassModePanel({
    super.key,
    required this.remainingQuota,
    required this.onViewScheduleTap,
    required this.onTodayClassTap,
  });

  final int remainingQuota;
  final VoidCallback onViewScheduleTap;
  final VoidCallback onTodayClassTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const _SectionLabel(title: 'CLASS PACK'),
        const SizedBox(height: AppConstants.gutterMd),
        _ClassPackCard(
          packName: '10-Class Studio Pack',
          validUntil: 'Valid until Dec 28, 2026',
          remainingSessions: remainingQuota,
          totalSessions: 10,
        ),
        const SizedBox(height: AppConstants.gutterXl),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const _SectionLabel(title: "TODAY'S CLASS"),
            GestureDetector(
              onTap: onViewScheduleTap,
              child: Text(
                'View Schedule',
                style: AppTypography.labelMd.copyWith(
                  color: colors.primary,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: AppConstants.gutterMd),
        _TodayClassCard(
          title: 'Pilates Reformer • 18:00 WIB',
          subtitle: 'Coach Nadia • Studio B',
          onTap: onTodayClassTap,
        ),
      ],
    );
  }
}

class _ClassPackCard extends StatelessWidget {
  const _ClassPackCard({
    required this.packName,
    required this.validUntil,
    required this.remainingSessions,
    required this.totalSessions,
  });

  final String packName;
  final String validUntil;
  final int remainingSessions;
  final int totalSessions;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final progress = totalSessions > 0
        ? remainingSessions / totalSessions
        : 0.0;
    final percentage = (progress * 100).round();

    return Container(
      padding: const EdgeInsets.all(AppConstants.gutterXl),
      decoration: BoxDecoration(
        color: colors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppConstants.radiusLg),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    packName,
                    style: AppTypography.titleLg.copyWith(
                      color: colors.onSurface,
                    ),
                  ),
                  const SizedBox(height: AppConstants.gutterXs),
                  Text(
                    validUntil,
                    style: AppTypography.bodySm.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              Icon(
                Icons.confirmation_number_outlined,
                color: colors.primary,
                size: 22,
              ),
            ],
          ),
          const SizedBox(height: AppConstants.gutterLg),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: '$remainingSessions ',
                      style: AppTypography.monoLg.copyWith(
                        color: colors.onSurface,
                      ),
                    ),
                    TextSpan(
                      text: 'of $totalSessions sessions left',
                      style: AppTypography.bodyMd.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                '$percentage%',
                style: AppTypography.monoSm.copyWith(color: colors.primary),
              ),
            ],
          ),
          const SizedBox(height: AppConstants.gutterSm),
          ClipRRect(
            borderRadius: BorderRadius.circular(AppConstants.radiusFull),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 8,
              backgroundColor: colors.surfaceContainerHigh,
              valueColor: AlwaysStoppedAnimation<Color>(colors.primary),
            ),
          ),
        ],
      ),
    );
  }
}

class _TodayClassCard extends StatelessWidget {
  const _TodayClassCard({
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Material(
      color: colors.surfaceContainer,
      borderRadius: BorderRadius.circular(AppConstants.radiusLg),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppConstants.radiusLg),
        child: Container(
          padding: const EdgeInsets.all(AppConstants.gutterXl),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppConstants.radiusLg),
            border: Border.all(color: colors.outlineVariant),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: AppTypography.titleMd.copyWith(
                            color: colors.onSurface,
                            fontFeatures: const [
                              FontFeature.tabularFigures(),
                            ],
                          ),
                        ),
                        const SizedBox(height: AppConstants.gutterXs),
                        Text(
                          subtitle,
                          style: AppTypography.bodyMd.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppConstants.gutterMd),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppConstants.gutterMd,
                      vertical: AppConstants.gutterXs,
                    ),
                    decoration: BoxDecoration(
                      color: colors.primaryContainer,
                      borderRadius: BorderRadius.circular(
                        AppConstants.radiusFull,
                      ),
                      border: Border.all(color: colors.outlineVariant),
                    ),
                    child: Text(
                      'Booked',
                      style: AppTypography.labelSm.copyWith(
                        color: colors.onPrimaryContainer,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppConstants.gutterMd),
              const Divider(),
              const SizedBox(height: AppConstants.gutterMd),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        Icon(
                          Icons.qr_code_2,
                          size: 18,
                          color: colors.primary,
                        ),
                        const SizedBox(width: AppConstants.gutterSm),
                        Flexible(
                          child: Text(
                            'Use center QR Access to enter studio',
                            style: AppTypography.bodySm.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    Icons.chevron_right,
                    size: 20,
                    color: colors.onSurfaceVariant,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FitnessModePanel extends StatelessWidget {
  const _FitnessModePanel({
    super.key,
    required this.onExploreTap,
    required this.onEquipmentTap,
  });

  final VoidCallback onExploreTap;
  final VoidCallback onEquipmentTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const _SectionLabel(title: 'OPEN GYM ACCESS'),
        const SizedBox(height: AppConstants.gutterMd),
        const _OpenGymPassCard(
          title: 'All-Access Fitness',
          validUntil: 'Valid until Dec 28, 2026',
          floorStatus: 'Senopati Floor • 24/60 active',
          operatingHours: '06:00–22:00',
        ),
        const SizedBox(height: AppConstants.gutterXl),
        Row(
          children: [
            Expanded(
              child: _QuickLinkCard(
                icon: Icons.explore_outlined,
                title: 'Explore Exercises',
                subtitle: 'Form & muscle guides',
                onTap: onExploreTap,
              ),
            ),
            const SizedBox(width: AppConstants.gutterMd),
            Expanded(
              child: _QuickLinkCard(
                icon: Icons.precision_manufacturing_outlined,
                title: 'Equipment Catalog',
                subtitle: 'Racks, cables & cardio',
                onTap: onEquipmentTap,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _OpenGymPassCard extends StatelessWidget {
  const _OpenGymPassCard({
    required this.title,
    required this.validUntil,
    required this.floorStatus,
    required this.operatingHours,
  });

  final String title;
  final String validUntil;
  final String floorStatus;
  final String operatingHours;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Container(
      padding: const EdgeInsets.all(AppConstants.gutterXl),
      decoration: BoxDecoration(
        color: colors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppConstants.radiusLg),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTypography.titleLg.copyWith(
                      color: colors.onSurface,
                    ),
                  ),
                  const SizedBox(height: AppConstants.gutterXs),
                  Text(
                    validUntil,
                    style: AppTypography.bodySm.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              _StatusBadge(
                label: 'Unlimited',
                backgroundColor: context.successContainerColor,
                textColor: context.onSuccessContainerColor,
              ),
            ],
          ),
          const SizedBox(height: AppConstants.gutterLg),
          const Divider(),
          const SizedBox(height: AppConstants.gutterMd),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                floorStatus,
                style: AppTypography.bodyMd.copyWith(color: colors.onSurface),
              ),
              Text(
                operatingHours,
                style: AppTypography.monoSm.copyWith(color: colors.primary),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _QuickLinkCard extends StatelessWidget {
  const _QuickLinkCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Material(
      color: colors.surfaceContainer,
      borderRadius: BorderRadius.circular(AppConstants.radiusLg),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppConstants.radiusLg),
        child: Container(
          padding: const EdgeInsets.all(AppConstants.gutterLg),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppConstants.radiusLg),
            border: Border.all(color: colors.outlineVariant),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, size: 22, color: colors.primary),
              const SizedBox(height: AppConstants.gutterSm),
              Text(
                title,
                style: AppTypography.titleSm.copyWith(color: colors.onSurface),
              ),
              const SizedBox(height: AppConstants.gutterXs),
              Text(
                subtitle,
                style: AppTypography.bodySm.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: AppTypography.labelMd.copyWith(
        color: context.colors.onSurfaceVariant,
        letterSpacing: 0.8,
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  const _StatusBadge({
    required this.label,
    required this.backgroundColor,
    required this.textColor,
    this.dotColor,
  });

  final String label;
  final Color backgroundColor;
  final Color textColor;
  final Color? dotColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppConstants.gutterMd,
        vertical: AppConstants.gutterXs,
      ),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(AppConstants.radiusFull),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (dotColor != null) ...[
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: dotColor,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: AppConstants.gutterXs),
          ],
          Text(
            label,
            style: AppTypography.labelSm.copyWith(color: textColor),
          ),
        ],
      ),
    );
  }
}

abstract final class _Constants {
  static const double avatarSize = 44.0;
}
