import 'package:flutter/material.dart';

/// Centralized color palette for EcoCycle Company.
abstract final class AppColors {
  /// Primary brand green.
  static const Color primary = Color(0xFF2E7D32);

  /// Secondary accent green.
  static const Color secondary = Color(0xFF66BB6A);

  /// Default page background color.
  static const Color background = Color(0xFFF7FAF7);

  /// Card and surface background color.
  static const Color surface = Color(0xFFFFFFFF);

  /// Primary text color.
  static const Color textPrimary = Color(0xFF1B1F1B);

  /// Secondary/muted text color.
  static const Color textSecondary = Color(0xFF5F6B5F);

  /// Error and destructive action color.
  static const Color error = Color(0xFFC62828);

  /// Dark background used on authentication screens.
  static const Color authBackground = Color(0xFF0F0E14);

  /// Elevated input and social button fill on dark authentication screens.
  static const Color authSurface = Color(0xFF191820);

  /// Subtle border color for dark authentication inputs and cards.
  static const Color authBorder = Color(0xFF2A2934);

  /// Primary violet accent color on authentication screens.
  static const Color authAccent = Color(0xFF846BFF);

  /// Leading icon violet color inside authentication inputs.
  static const Color authIcon = Color(0xFF936BFF);

  /// Primary text color on dark authentication screens.
  static const Color authTextPrimary = Color(0xFFFFFFFF);

  /// Secondary/subtitle text color on dark authentication screens.
  static const Color authTextSecondary = Color(0xFFB3B2BE);

  /// Muted hint and divider text color on dark authentication screens.
  static const Color authTextMuted = Color(0xFF8E8D99);

  /// Login button gradient start (cornflower blue).
  static const Color authButtonStart = Color(0xFF6294FF);

  /// Login button gradient middle (indigo-violet).
  static const Color authButtonMid = Color(0xFF6F5CFF);

  /// Login button gradient end (vivid purple).
  static const Color authButtonEnd = Color(0xFF7B33F5);
}
