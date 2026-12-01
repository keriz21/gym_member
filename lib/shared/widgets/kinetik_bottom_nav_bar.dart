import 'package:gym_member/core/constants/app_constants.dart';
import 'package:gym_member/core/theme/app_typography.dart';
import 'package:material_ui/material_ui.dart';

/// Universal 5-slot bottom navigation bar with elevated rounded QR CTA.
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
    final colors = Theme.of(context).colorScheme;

    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.topCenter,
      children: [
        Container(
          margin: const EdgeInsets.only(top: _Constants.qrProtrusion),
          decoration: BoxDecoration(
            color: colors.surfaceContainerLow,
            border: Border(
              top: BorderSide(color: colors.outlineVariant),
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
                  const Expanded(
                    child: SizedBox(height: _Constants.tabHeight),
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
        ),
        Positioned(
          top: 0,
          child: _CenterQrButton(onTap: onQrTap),
        ),
      ],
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
    final colors = Theme.of(context).colorScheme;
    final color = isSelected ? colors.primary : colors.onSurfaceVariant;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppConstants.radiusMd),
      child: SizedBox(
        height: _Constants.tabHeight,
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
    final colors = Theme.of(context).colorScheme;

    return Container(
      width: _Constants.qrButtonSize,
      height: _Constants.qrButtonSize,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: colors.surface,
          width: 3,
        ),
      ),
      child: Material(
        color: colors.primary,
        shape: const CircleBorder(),
        child: InkWell(
          onTap: onTap,
          customBorder: const CircleBorder(),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.qr_code_2,
                size: 26,
                color: colors.onPrimary,
              ),
              Text(
                'QR',
                style: AppTypography.labelSm.copyWith(
                  fontSize: 10,
                  height: 1.1,
                  color: colors.onPrimary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

abstract final class _Constants {
  static const double tabHeight = 48.0;
  static const double qrButtonSize = 62.0;
  static const double qrProtrusion = 16.0;
}
