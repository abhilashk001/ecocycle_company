import 'package:ecocycle_company/core/app_color/app_colors.dart';
import 'package:flutter/material.dart';

/// Full-width blue-to-purple gradient CTA button with loading state.
class GradientLoginButton extends StatelessWidget {
  const GradientLoginButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.isLoading = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;

  static const _borderRadius = BorderRadius.all(Radius.circular(14));

  @override
  Widget build(BuildContext context) {
    final enabled = !isLoading && onPressed != null;

    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: _borderRadius,
        gradient: const LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [
            AppColors.authButtonStart,
            AppColors.authButtonMid,
            AppColors.authButtonEnd,
          ],
          stops: [0.0, 0.48, 1.0],
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x406F5CFF),
            blurRadius: 18,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: _borderRadius,
        child: InkWell(
          onTap: enabled ? onPressed : null,
          borderRadius: _borderRadius,
          splashColor: const Color(0x28FFFFFF),
          highlightColor: const Color(0x14FFFFFF),
          child: SizedBox(
            width: double.infinity,
            height: 54,
            child: Center(
              child: isLoading
                  ? const SizedBox(
                      width: 22,
                      height: 22,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.2,
                        valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                      ),
                    )
                  : Text(
                      label,
                      style: const TextStyle(
                        color: AppColors.authTextPrimary,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.2,
                      ),
                    ),
            ),
          ),
        ),
      ),
    );
  }
}
