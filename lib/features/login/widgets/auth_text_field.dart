import 'package:ecocycle_company/core/app_color/app_colors.dart';
import 'package:flutter/material.dart';

/// Dark-surface rounded text form field styled for authentication screens.
class AuthTextField extends StatelessWidget {
  const AuthTextField({
    super.key,
    required this.controller,
    required this.hintText,
    required this.prefixIcon,
    this.validator,
    this.obscureText = false,
    this.keyboardType,
    this.textInputAction,
    this.autofillHints,
    this.onFieldSubmitted,
    this.suffixIcon,
  });

  final TextEditingController controller;
  final String hintText;
  final IconData prefixIcon;
  final String? Function(String?)? validator;
  final bool obscureText;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final Iterable<String>? autofillHints;
  final ValueChanged<String>? onFieldSubmitted;
  final Widget? suffixIcon;

  static const _borderRadius = BorderRadius.all(Radius.circular(14));

  OutlineInputBorder _buildBorder(Color color, {double width = 1}) {
    return OutlineInputBorder(
      borderRadius: _borderRadius,
      borderSide: BorderSide(color: color, width: width),
    );
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: validator,
      obscureText: obscureText,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      autofillHints: autofillHints,
      onFieldSubmitted: onFieldSubmitted,
      cursorColor: AppColors.authAccent,
      style: const TextStyle(
        color: AppColors.authTextPrimary,
        fontSize: 15,
        fontWeight: FontWeight.w400,
      ),
      decoration: InputDecoration(
        filled: true,
        fillColor: AppColors.authSurface,
        hintText: hintText,
        hintStyle: const TextStyle(
          color: AppColors.authTextMuted,
          fontSize: 15,
          fontWeight: FontWeight.w400,
        ),
        errorStyle: const TextStyle(color: Color(0xFFFF6B6B), fontSize: 12),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 18,
        ),
        prefixIcon: Padding(
          padding: const EdgeInsets.only(left: 16, right: 12),
          child: Icon(prefixIcon, color: AppColors.authIcon, size: 21),
        ),
        prefixIconConstraints: const BoxConstraints(
          minWidth: 48,
          minHeight: 24,
        ),
        suffixIcon: suffixIcon,
        border: _buildBorder(AppColors.authBorder),
        enabledBorder: _buildBorder(AppColors.authBorder),
        focusedBorder: _buildBorder(AppColors.authAccent, width: 1.4),
        errorBorder: _buildBorder(const Color(0xFFFF6B6B)),
        focusedErrorBorder: _buildBorder(const Color(0xFFFF6B6B), width: 1.4),
      ),
    );
  }
}
