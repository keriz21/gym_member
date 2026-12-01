import 'package:gym_member/core/constants/app_constants.dart';
import 'package:gym_member/core/theme/app_colors.dart';
import 'package:gym_member/core/theme/app_typography.dart';
import 'package:material_ui/material_ui.dart';

/// Universal 5-slot bottom navigation bar with centered Electric Lime QR CTA.
class KinetikBottomNavBar extends StatelessWidget {
  const KinetikBottomNavBar({
    super.key,
    required this.selectedIndex,
    required this.onTabSelected,
    required this.onQrTap,
  });

  final int selectedIndex;
  final ValueChanged<int> onTabSelected;
  final VoidCallback onQrTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.surfaceContainerLow,
        border: Border(
          top: BorderSide(color: AppColors.outlineVariant),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppConstants.gutterSm,
            vertical: AppConstants.gutterSm,
          ),
          child: Row(
            children: [
              Expanded(
                child: _NavTabItem(
                  icon: Icons.home_outlined,
                  activeIcon: Icons.home_rounded,
                  label: 'Home',
                  isSelected: selectedIndex == 0,
                  onTap: () => onTabSelected(0),
                ),
              ),
              Expanded(
                child: _NavTabItem(
                  icon: Icons.calendar_today_outlined,
                  activeIcon: Icons.calendar_today,
                  label: 'Classes',
                  isSelected: selectedIndex == 1,
                  onTap: () => onTabSelected(1),
                ),
              ),
              Expanded(
                child: _CenterQrButton(onTap: onQrTap),
              ),
              Expanded(
                child: _NavTabItem(
                  icon: Icons.fitness_center_outlined,
                  activeIcon: Icons.fitness_center,
                  label: 'Fitness',
                  isSelected: selectedIndex == 3,
                  onTap: () => onTabSelected(3),
                ),
              ),
              Expanded(
                child: _NavTabItem(
                  icon: Icons.history_outlined,
                  activeIcon: Icons.history,
                  label: 'History',
                  isSelected: selectedIndex == 4,
                  onTap: () => onTabSelected(4),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavTabItem extends StatelessWidget {
  const _NavTabItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final IconData icon;
  final IconData activeIcon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = isSelected
        ? AppColors.primary
        : AppColors.onSurfaceVariant;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppConstants.radiusMd),
      child: SizedBox(
        height: 48,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isSelected ? activeIcon : icon,
              size: 22,
              color: color,
            ),
            const SizedBox(height: AppConstants.gutterXs),
            Text(
              label,
              style: AppTypography.labelSm.copyWith(color: color),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}

class _CenterQrButton extends StatelessWidget {
  const _CenterQrButton({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.primary,
      borderRadius: BorderRadius.circular(AppConstants.radiusLg),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppConstants.radiusLg),
        child: SizedBox(
          height: 48,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.qr_code_2,
                size: 24,
                color: AppColors.onPrimary,
              ),
              const SizedBox(height: 2),
              Text(
                'QR',
                style: AppTypography.labelSm.copyWith(
                  color: AppColors.onPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
