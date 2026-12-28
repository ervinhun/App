import 'package:material_ui/material_ui.dart';

import 'package:app/core/theme/app_colors.dart';

/// The [AppColors] that change with the theme: `context.palette.textPrimary`
/// is [AppColors.textPrimary] in the light theme and
/// [AppColors.darkTextPrimary] in the dark one.
class AppPalette {
  const AppPalette._({
    required this.canvas,
    required this.surface,
    required this.surfaceBlue,
    required this.textPrimary,
    required this.textSecondary,
    required this.brandPrimary,
    required this.brandAccent,
  });

  final Color canvas;
  final Color surface;
  final Color surfaceBlue;
  final Color textPrimary;
  final Color textSecondary;
  final Color brandPrimary;
  final Color brandAccent;

  static const light = AppPalette._(
    canvas: AppColors.canvas,
    surface: AppColors.surface,
    surfaceBlue: AppColors.surfaceBlue,
    textPrimary: AppColors.textPrimary,
    textSecondary: AppColors.textSecondary,
    brandPrimary: AppColors.brandPrimary,
    brandAccent: AppColors.brandAccent,
  );

  // The dark theme has a single brand colour, as in the add food screen.
  static const dark = AppPalette._(
    canvas: AppColors.darkCanvas,
    surface: AppColors.darkSurface,
    surfaceBlue: AppColors.darkSurfaceBlue,
    textPrimary: AppColors.darkTextPrimary,
    textSecondary: AppColors.darkTextSecondary,
    brandPrimary: AppColors.darkBrandPrimary,
    brandAccent: AppColors.darkBrandPrimary,
  );
}

extension AppPaletteOf on BuildContext {
  AppPalette get palette => Theme.of(this).brightness == Brightness.dark
      ? AppPalette.dark
      : AppPalette.light;
}
