import 'package:ecocycle_company/core/app_color/app_colors.dart';
import 'package:ecocycle_company/core/constants/app_constants.dart';
import 'package:ecocycle_company/features/splash/controller/splash_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Initial splash screen shown on startup before routing to home.
class SplashView extends GetView<SplashController> {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.recycling, size: 72, color: AppColors.primary),
            const SizedBox(height: 16),
            Text(
              AppConstants.appName,
              style: textTheme.headlineSmall?.copyWith(
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 24),
            const CircularProgressIndicator(color: AppColors.primary),
          ],
        ),
      ),
    );
  }
}
