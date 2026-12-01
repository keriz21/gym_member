import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gym_member/core/theme/app_colors.dart';
import 'package:gym_member/core/theme/app_typography.dart';
import 'package:gym_member/features/classes/presentation/screens/class_schedule_screen.dart';
import 'package:gym_member/features/fitness/presentation/screens/fitness_open_gym_screen.dart';
import 'package:gym_member/features/home/presentation/providers/home_provider.dart';
import 'package:gym_member/features/home/presentation/screens/home_screen.dart';
import 'package:gym_member/features/qr_access/presentation/providers/qr_access_provider.dart';
import 'package:gym_member/features/qr_access/presentation/screens/qr_access_screen.dart';
import 'package:gym_member/shared/widgets/kinetik_bottom_nav_bar.dart';
import 'package:material_ui/material_ui.dart';

/// Main application shell hosting the 4 primary tabs and center QR modal.
class MainShellScreen extends ConsumerWidget {
  const MainShellScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedIndex = ref.watch(selectedNavIndexProvider);
    final activeMode = ref.watch(homeModeProvider);

    return Scaffold(
      backgroundColor: AppColors.surface,
      body: switch (selectedIndex) {
        0 => const HomeScreen(),
        1 => const ClassScheduleScreen(),
        3 => const FitnessOpenGymScreen(),
        4 => const _PlaceholderTab(title: 'Visit History'),
        _ => const HomeScreen(),
      },
      bottomNavigationBar: KinetikBottomNavBar(
        selectedIndex: selectedIndex,
        onTabSelected: (index) {
          ref.read(selectedNavIndexProvider.notifier).select(index);
        },
        onQrTap: () {
          final mode = activeMode == GymMode.classMode
              ? QrEntryMode.classMode
              : QrEntryMode.fitness;
          Navigator.of(context).push(
            MaterialPageRoute<void>(
              fullscreenDialog: true,
              builder: (_) => QrAccessScreen(initialEntryMode: mode),
            ),
          );
        },
      ),
    );
  }
}

class _PlaceholderTab extends StatelessWidget {
  const _PlaceholderTab({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        '$title (Coming Soon)',
        style: AppTypography.bodyMd.copyWith(
          color: AppColors.onSurfaceVariant,
        ),
      ),
    );
  }
}
