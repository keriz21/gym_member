import 'package:gym_member/core/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// Semantic color helpers that adapt between Dark Boutique and Light Mode.
extension ThemeColorsX on BuildContext {
  bool get isDarkMode => Theme.of(this).brightness == Brightness.dark;

  ColorScheme get colors => Theme.of(this).colorScheme;

  Color get successColor =>
      isDarkMode ? AppColors.success : AppColors.lightSuccess;

  Color get successContainerColor =>
      isDarkMode ? AppColors.successContainer : AppColors.lightSuccessContainer;

  Color get onSuccessContainerColor => isDarkMode
      ? AppColors.onSuccessContainer
      : AppColors.lightOnSuccessContainer;

  Color get warningColor =>
      isDarkMode ? AppColors.warning : AppColors.lightWarning;

  Color get warningContainerColor =>
      isDarkMode ? AppColors.warningContainer : AppColors.lightWarningContainer;

  Color get onWarningContainerColor => isDarkMode
      ? AppColors.onWarningContainer
      : AppColors.lightOnWarningContainer;
}
