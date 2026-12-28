import 'package:material_ui/material_ui.dart';

import 'package:app/core/theme/app_colors.dart';

abstract final class AppTheme {
  static ThemeData get light => ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.brandPrimary,
      primary: AppColors.brandPrimary,
      surface: AppColors.surface,
      onSurface: AppColors.textPrimary,
      onSurfaceVariant: AppColors.textSecondary,
      error: AppColors.statusSoon,
    ),
    scaffoldBackgroundColor: AppColors.canvas,
    fontFamily: 'Nunito',
    // Every sheet (see showAppSheet).
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: AppColors.canvas,
      showDragHandle: true,
      dragHandleColor: AppColors.textSecondary,
      dragHandleSize: Size(40, 4),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
    ),
  );

  /// The settings screens, the dashboard and the sheets follow it so far
  /// (see AppPalette): the rest of the app still reads [AppColors] directly.
  static ThemeData get dark => ThemeData(
    colorScheme: ColorScheme.fromSeed(
      brightness: Brightness.dark,
      seedColor: AppColors.brandPrimary,
      primary: AppColors.darkBrandPrimary,
      surface: AppColors.darkSurface,
      onSurface: AppColors.darkTextPrimary,
      onSurfaceVariant: AppColors.darkTextSecondary,
      error: AppColors.statusSoon,
    ),
    scaffoldBackgroundColor: AppColors.darkCanvas,
    fontFamily: 'Nunito',
    // Every sheet (see showAppSheet), as in [light].
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: AppColors.darkCanvas,
      showDragHandle: true,
      dragHandleColor: AppColors.darkTextSecondary,
      dragHandleSize: Size(40, 4),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
    ),
  );
}
