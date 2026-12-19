import 'dart:math' as math;

import 'package:ecocycle_company/core/app_color/app_colors.dart';
import 'package:flutter/material.dart';

/// Supported third-party authentication providers shown on the login screen.
enum SocialLoginProvider { google, apple, github }

/// Horizontal row of dark social authentication buttons (Google, Apple, GitHub).
class SocialLoginRow extends StatelessWidget {
  const SocialLoginRow({super.key, required this.onProviderTap});

  final ValueChanged<SocialLoginProvider> onProviderTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _SocialButton(
            semanticLabel: 'Continue with Google',
            onTap: () => onProviderTap(SocialLoginProvider.google),
            child: const SizedBox(
              width: 24,
              height: 24,
              child: CustomPaint(painter: _GoogleLogoPainter()),
            ),
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: _SocialButton(
            semanticLabel: 'Continue with Apple',
            onTap: () => onProviderTap(SocialLoginProvider.apple),
            child: const Icon(
              Icons.apple,
              color: AppColors.authTextPrimary,
              size: 27,
            ),
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: _SocialButton(
            semanticLabel: 'Continue with GitHub',
            onTap: () => onProviderTap(SocialLoginProvider.github),
            child: const SizedBox(
              width: 24,
              height: 24,
              child: CustomPaint(painter: _GitHubLogoPainter()),
            ),
          ),
        ),
      ],
    );
  }
}

class _SocialButton extends StatelessWidget {
  const _SocialButton({
    required this.semanticLabel,
    required this.onTap,
    required this.child,
  });

  final String semanticLabel;
  final VoidCallback onTap;
  final Widget child;

  static const _borderRadius = BorderRadius.all(Radius.circular(14));

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: semanticLabel,
      child: Material(
        color: AppColors.authSurface,
        shape: const RoundedRectangleBorder(
          borderRadius: _borderRadius,
          side: BorderSide(color: AppColors.authBorder),
        ),
        child: InkWell(
          onTap: onTap,
          borderRadius: _borderRadius,
          splashColor: const Color(0x18846BFF),
          highlightColor: const Color(0x10FFFFFF),
          child: SizedBox(height: 56, child: Center(child: child)),
        ),
      ),
    );
  }
}

class _GoogleLogoPainter extends CustomPainter {
  const _GoogleLogoPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final outerRadius = math.min(size.width, size.height) * 0.46;
    final strokeWidth = outerRadius * 0.42;
    final midRadius = outerRadius - strokeWidth / 2;
    final arcRect = Rect.fromCircle(center: center, radius: midRadius);

    canvas.save();
    canvas.clipPath(
      Path()..addOval(Rect.fromCircle(center: center, radius: outerRadius)),
    );

    Paint arcPaint(Color color) => Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.butt;

    // Red top arc
    canvas.drawArc(
      arcRect,
      208 * math.pi / 180,
      110 * math.pi / 180,
      false,
      arcPaint(const Color(0xFFEA4335)),
    );

    // Yellow left arc
    canvas.drawArc(
      arcRect,
      146 * math.pi / 180,
      64 * math.pi / 180,
      false,
      arcPaint(const Color(0xFFFBBC05)),
    );

    // Green bottom arc
    canvas.drawArc(
      arcRect,
      42 * math.pi / 180,
      106 * math.pi / 180,
      false,
      arcPaint(const Color(0xFF34A853)),
    );

    // Blue right-bottom arc + horizontal bar
    const blue = Color(0xFF4285F4);
    canvas.drawArc(
      arcRect,
      -2 * math.pi / 180,
      46 * math.pi / 180,
      false,
      arcPaint(blue),
    );
    canvas.drawRect(
      Rect.fromLTRB(
        center.dx,
        center.dy - strokeWidth * 0.44,
        center.dx + outerRadius,
        center.dy + strokeWidth * 0.44,
      ),
      Paint()..color = blue,
    );

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _GitHubLogoPainter extends CustomPainter {
  const _GitHubLogoPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final bounds = Offset.zero & size;
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) * 0.46;

    // Save layer so BlendMode.clear cuts out the Octocat silhouette cleanly.
    canvas.saveLayer(bounds, Paint());

    canvas.drawCircle(center, radius, Paint()..color = Colors.white);

    final clearPaint = Paint()..blendMode = BlendMode.clear;

    // Head dome
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: center + Offset(0, -radius * 0.05),
          width: radius * 1.08,
          height: radius * 0.84,
        ),
        Radius.circular(radius * 0.42),
      ),
      clearPaint,
    );

    // Cat ears
    final leftEar = Path()
      ..moveTo(center.dx - radius * 0.46, center.dy - radius * 0.16)
      ..lineTo(center.dx - radius * 0.44, center.dy - radius * 0.56)
      ..quadraticBezierTo(
        center.dx - radius * 0.36,
        center.dy - radius * 0.58,
        center.dx - radius * 0.14,
        center.dy - radius * 0.38,
      )
      ..close();
    canvas.drawPath(leftEar, clearPaint);

    final rightEar = Path()
      ..moveTo(center.dx + radius * 0.46, center.dy - radius * 0.16)
      ..lineTo(center.dx + radius * 0.44, center.dy - radius * 0.56)
      ..quadraticBezierTo(
        center.dx + radius * 0.36,
        center.dy - radius * 0.58,
        center.dx + radius * 0.14,
        center.dy - radius * 0.38,
      )
      ..close();
    canvas.drawPath(rightEar, clearPaint);

    // Neck and body reaching bottom perimeter
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTRB(
          center.dx - radius * 0.25,
          center.dy + radius * 0.26,
          center.dx + radius * 0.25,
          center.dy + radius * 1.06,
        ),
        Radius.circular(radius * 0.20),
      ),
      clearPaint,
    );

    // Curly Octocat tail on bottom-left
    final tailPath = Path()
      ..moveTo(center.dx - radius * 0.22, center.dy + radius * 0.72)
      ..cubicTo(
        center.dx - radius * 0.48,
        center.dy + radius * 0.76,
        center.dx - radius * 0.56,
        center.dy + radius * 0.54,
        center.dx - radius * 0.72,
        center.dy + radius * 0.50,
      );
    canvas.drawPath(
      tailPath,
      Paint()
        ..blendMode = BlendMode.clear
        ..style = PaintingStyle.stroke
        ..strokeWidth = radius * 0.13
        ..strokeCap = StrokeCap.round,
    );

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
