import 'package:ecocycle_company/core/app_color/app_colors.dart';
import 'package:flutter/material.dart';

/// Application-wide Material 3 theme configuration.
abstract final class AppTheme {
  /// Default light theme using [AppColors].
  static ThemeData get light => ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      surface: AppColors.surface,
      error: AppColors.error,
    ),
    scaffoldBackgroundColor: AppColors.background,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.primary,
      foregroundColor: AppColors.surface,
      centerTitle: true,
    ),
  );
}
