import 'package:gym_member/core/constants/app_constants.dart';
import 'package:gym_member/core/theme/app_theme.dart';
import 'package:gym_member/shared/widgets/main_shell_screen.dart';
import 'package:material_ui/material_ui.dart';

/// Root application widget for Kinetik Studio.
class KinetikApp extends StatelessWidget {
  const KinetikApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const MainShellScreen(),
    );
  }
}
