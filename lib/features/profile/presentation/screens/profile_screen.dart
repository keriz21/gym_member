import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gym_member/core/constants/app_constants.dart';
import 'package:gym_member/core/theme/app_colors.dart';
import 'package:gym_member/core/theme/app_typography.dart';
import 'package:gym_member/features/profile/presentation/providers/theme_provider.dart';
import 'package:material_ui/material_ui.dart';

/// Member Profile & App Settings screen with Dark Mode toggle.
class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);
    final isDark = themeMode == ThemeMode.dark;
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colors.surface,
      body: Column(
        children: [
          _ProfileTopBar(onBack: () => Navigator.of(context).pop()),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(
                horizontal: AppConstants.pageMargin,
                vertical: AppConstants.gutterXl,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const _MemberIdentityCard(),
                  const SizedBox(height: AppConstants.gutterXl),
                  _SectionLabel(title: 'APPEARANCE', color: colors.onSurfaceVariant),
                  const SizedBox(height: AppConstants.gutterMd),
                  _AppearanceSettingsCard(
                    isDark: isDark,
                    onDarkModeChanged: (value) {
                      ref.read(themeModeProvider.notifier).setDarkMode(value);
                    },
                  ),
                  const SizedBox(height: AppConstants.gutterXl),
                  _SectionLabel(title: 'MEMBERSHIP', color: colors.onSurfaceVariant),
                  const SizedBox(height: AppConstants.gutterMd),
                  const _MembershipInfoCard(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ProfileTopBar extends StatelessWidget {
  const _ProfileTopBar({required this.onBack});

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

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
            vertical: AppConstants.gutterMd,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Material(
                color: colors.surfaceContainer,
                shape: CircleBorder(
                  side: BorderSide(color: colors.outlineVariant),
                ),
                child: InkWell(
                  onTap: onBack,
                  customBorder: const CircleBorder(),
                  child: SizedBox(
                    width: AppConstants.minTouchTarget,
                    height: AppConstants.minTouchTarget,
                    child: Icon(
                      Icons.arrow_back,
                      size: 20,
                      color: colors.onSurface,
                    ),
                  ),
                ),
              ),
              Text(
                'Profile',
                style: AppTypography.titleLg.copyWith(color: colors.onSurface),
              ),
              const SizedBox(
                width: AppConstants.minTouchTarget,
                height: AppConstants.minTouchTarget,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MemberIdentityCard extends StatelessWidget {
  const _MemberIdentityCard();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      padding: const EdgeInsets.all(AppConstants.gutterXl),
      decoration: BoxDecoration(
        color: colors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppConstants.radiusLg),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Row(
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: colors.surfaceContainerHigh,
              shape: BoxShape.circle,
              border: Border.all(color: colors.outlineVariant),
            ),
            alignment: Alignment.center,
            child: Text(
              'R',
              style: AppTypography.headlineMd.copyWith(color: colors.primary),
            ),
          ),
          const SizedBox(width: AppConstants.gutterLg),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Raka Pratama',
                  style: AppTypography.titleLg.copyWith(
                    color: colors.onSurface,
                  ),
                ),
                const SizedBox(height: AppConstants.gutterXs),
                Text(
                  'ID: M-1042 • ${AppConstants.defaultBranch}',
                  style: AppTypography.bodySm.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppConstants.gutterMd,
              vertical: AppConstants.gutterXs,
            ),
            decoration: BoxDecoration(
              color: isDark
                  ? AppColors.successContainer
                  : AppColors.lightSuccessContainer,
              borderRadius: BorderRadius.circular(AppConstants.radiusFull),
            ),
            child: Text(
              'Active',
              style: AppTypography.labelSm.copyWith(
                color: isDark
                    ? AppColors.onSuccessContainer
                    : AppColors.lightOnSuccessContainer,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AppearanceSettingsCard extends StatelessWidget {
  const _AppearanceSettingsCard({
    required this.isDark,
    required this.onDarkModeChanged,
  });

  final bool isDark;
  final ValueChanged<bool> onDarkModeChanged;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppConstants.gutterLg,
        vertical: AppConstants.gutterMd,
      ),
      decoration: BoxDecoration(
        color: colors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppConstants.radiusLg),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Row(
              children: [
                Icon(
                  isDark ? Icons.dark_mode_outlined : Icons.light_mode_outlined,
                  size: 22,
                  color: colors.primary,
                ),
                const SizedBox(width: AppConstants.gutterMd),
                Flexible(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Dark Mode',
                        style: AppTypography.titleSm.copyWith(
                          color: colors.onSurface,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        isDark ? 'Dark Boutique theme active' : 'Light theme active',
                        style: AppTypography.bodySm.copyWith(
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Switch.adaptive(
            value: isDark,
            activeTrackColor: colors.primary,
            activeThumbColor: colors.onPrimary,
            onChanged: onDarkModeChanged,
          ),
        ],
      ),
    );
  }
}

class _MembershipInfoCard extends StatelessWidget {
  const _MembershipInfoCard();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(AppConstants.gutterLg),
      decoration: BoxDecoration(
        color: colors.surfaceContainer,
        borderRadius: BorderRadius.circular(AppConstants.radiusLg),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Column(
        children: [
          _InfoRow(
            label: 'Home Studio',
            value: AppConstants.defaultBranch,
            colors: colors,
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: AppConstants.gutterMd),
            child: Divider(),
          ),
          _InfoRow(
            label: 'Class Pack',
            value: '10-Class Studio Pack',
            colors: colors,
          ),
          const Padding(
            padding: EdgeInsets.symmetric(vertical: AppConstants.gutterMd),
            child: Divider(),
          ),
          _InfoRow(
            label: 'Open Gym',
            value: 'All-Access Fitness',
            colors: colors,
          ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({
    required this.label,
    required this.value,
    required this.colors,
  });

  final String label;
  final String value;
  final ColorScheme colors;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: AppTypography.bodyMd.copyWith(color: colors.onSurfaceVariant),
        ),
        Text(
          value,
          style: AppTypography.titleSm.copyWith(color: colors.onSurface),
        ),
      ],
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel({
    required this.title,
    required this.color,
  });

  final String title;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: AppTypography.labelMd.copyWith(
        color: color,
        letterSpacing: 0.8,
      ),
    );
  }
}
