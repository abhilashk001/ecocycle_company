import 'package:ecocycle_company/core/app_color/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Shared dark cosmic scaffold with ambient purple glow and light status bar.
class AuthScaffold extends StatelessWidget {
  const AuthScaffold({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.light,
      child: Scaffold(
        backgroundColor: AppColors.authBackground,
        body: Stack(
          children: [
            const _AmbientGlow(),
            SafeArea(child: child),
          ],
        ),
      ),
    );
  }
}

class _AmbientGlow extends StatelessWidget {
  const _AmbientGlow();

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Stack(
        children: [
          Positioned(
            top: -50,
            right: -60,
            child: Container(
              width: 280,
              height: 280,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [Color(0x266B4BFF), Color(0x006B4BFF)],
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 80,
            left: -90,
            child: Container(
              width: 260,
              height: 260,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [Color(0x145B7BFF), Color(0x005B7BFF)],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
