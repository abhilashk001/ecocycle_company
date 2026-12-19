import 'package:ecocycle_company/core/app_color/app_colors.dart';
import 'package:ecocycle_company/core/constants/app_constants.dart';
import 'package:ecocycle_company/features/dummy_splash/controller/dummy_splash_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Dummy splash screen placeholder registered under `AppRoutes.dummySplash`.
class DummySplashView extends GetView<DummySplashController> {
  const DummySplashView({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.eco, size: 72, color: AppColors.primary),
              const SizedBox(height: 16),
              Text(
                AppConstants.appName,
                style: textTheme.headlineSmall?.copyWith(
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Dummy Splash Screen',
                style: textTheme.bodyMedium?.copyWith(
                  color: AppColors.textSecondary,
                ),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: controller.goToHome,
                child: const Text('Continue to Home'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
