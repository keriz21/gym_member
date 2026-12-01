import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gym_member/core/constants/app_constants.dart';
import 'package:gym_member/core/theme/app_theme.dart';
import 'package:gym_member/features/profile/presentation/providers/theme_provider.dart';
import 'package:gym_member/shared/widgets/main_shell_screen.dart';
import 'package:material_ui/material_ui.dart';

/// Root application widget for Kinetik Studio.
class KinetikApp extends ConsumerWidget {
  const KinetikApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeModeProvider);

    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeMode,
      home: const MainShellScreen(),
    );
  }
}
