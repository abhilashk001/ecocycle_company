import 'package:ecocycle_company/core/app_color/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

/// Displays consistent dark-themed feedback messages across auth flows.
abstract final class AuthFeedback {
  /// Shows a floating snackbar when a valid scaffold context is mounted.
  static void show(String message, {bool isError = false}) {
    final context = Get.context;
    if (context == null) return;
    final messenger = ScaffoldMessenger.maybeOf(context);
    if (messenger == null) return;

    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            message,
            style: const TextStyle(color: AppColors.authTextPrimary),
          ),
          backgroundColor: isError
              ? const Color(0xFF341820)
              : AppColors.authSurface,
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(
              color: isError ? const Color(0xFFFF6B6B) : AppColors.authBorder,
            ),
          ),
        ),
      );
  }
}
