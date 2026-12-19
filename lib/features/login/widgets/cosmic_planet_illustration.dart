import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Decorative glowing purple ringed planet with surrounding star sparkles.
class CosmicPlanetIllustration extends StatelessWidget {
  const CosmicPlanetIllustration({super.key, this.size = 132});

  /// Overall width and height bounding size of the illustration.
  final double size;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size * 0.88,
      child: CustomPaint(painter: _CosmicPlanetPainter()),
    );
  }
}

class _CosmicPlanetPainter extends CustomPainter {
  static const double _ringTiltRadians = -0.42;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width * 0.52, size.height * 0.52);
    final planetRadius = math.min(size.width, size.height) * 0.30;
    final ringRect = Rect.fromCenter(
      center: Offset.zero,
      width: planetRadius * 3.05,
      height: planetRadius * 0.92,
    );

    _drawOuterGlow(canvas, center, planetRadius);
    _drawRingHalf(
      canvas: canvas,
      center: center,
      ringRect: ringRect,
      startAngle: math.pi,
      sweepAngle: math.pi,
      strokeWidth: planetRadius * 0.11,
      isFront: false,
    );
    _drawPlanetSphere(canvas, center, planetRadius);
    _drawRingHalf(
      canvas: canvas,
      center: center,
      ringRect: ringRect,
      startAngle: -0.05,
      sweepAngle: math.pi + 0.10,
      strokeWidth: planetRadius * 0.115,
      isFront: true,
    );
    _drawSparkles(canvas, center, planetRadius);
  }

  void _drawOuterGlow(Canvas canvas, Offset center, double radius) {
    final glowPaint = Paint()
      ..color = const Color(0x557B4DFF)
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, radius * 0.65);
    canvas.drawCircle(center, radius * 1.15, glowPaint);
  }

  void _drawPlanetSphere(Canvas canvas, Offset center, double radius) {
    final sphereRect = Rect.fromCircle(center: center, radius: radius);
    final clipPath = Path()..addOval(sphereRect);

    canvas.save();
    canvas.clipPath(clipPath);

    // Base 3D radial shading from top-left highlight to deep violet shadow.
    final basePaint = Paint()
      ..shader = const RadialGradient(
        center: Alignment(-0.42, -0.45),
        radius: 1.18,
        colors: [
          Color(0xFFB3AAFF),
          Color(0xFF8C73FF),
          Color(0xFF693CF3),
          Color(0xFF4718C7),
        ],
        stops: [0.0, 0.34, 0.72, 1.0],
      ).createShader(sphereRect);
    canvas.drawCircle(center, radius, basePaint);

    // Soft atmospheric nebula bands across the sphere surface.
    final bandPaintLight = Paint()
      ..color = const Color(0x28B8ADFF)
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, radius * 0.24);
    canvas.drawOval(
      Rect.fromCenter(
        center: center + Offset(-radius * 0.18, -radius * 0.22),
        width: radius * 1.35,
        height: radius * 0.42,
      ),
      bandPaintLight,
    );

    final bandPaintDark = Paint()
      ..color = const Color(0x363A10A8)
      ..maskFilter = MaskFilter.blur(BlurStyle.normal, radius * 0.26);
    canvas.drawOval(
      Rect.fromCenter(
        center: center + Offset(radius * 0.25, radius * 0.34),
        width: radius * 1.5,
        height: radius * 0.55,
      ),
      bandPaintDark,
    );

    // Top-left glossy highlight and subtle lower-right rim reflection.
    final specularPaint = Paint()
      ..shader = const RadialGradient(
        center: Alignment(-0.48, -0.50),
        radius: 0.48,
        colors: [Color(0x66FFFFFF), Color(0x00FFFFFF)],
      ).createShader(sphereRect);
    canvas.drawCircle(center, radius, specularPaint);

    final rimPaint = Paint()
      ..shader = const RadialGradient(
        center: Alignment(0.55, 0.55),
        radius: 0.85,
        colors: [Color(0x389E87FF), Color(0x009E87FF)],
      ).createShader(sphereRect);
    canvas.drawCircle(center, radius, rimPaint);

    canvas.restore();
  }

  void _drawRingHalf({
    required Canvas canvas,
    required Offset center,
    required Rect ringRect,
    required double startAngle,
    required double sweepAngle,
    required double strokeWidth,
    required bool isFront,
  }) {
    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(_ringTiltRadians);

    final glowPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth * 1.9
      ..strokeCap = StrokeCap.round
      ..color = Color(isFront ? 0x488E72FF : 0x337B5CFF)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4);
    canvas.drawArc(ringRect, startAngle, sweepAngle, false, glowPaint);

    final ringPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..shader = LinearGradient(
        colors: isFront
            ? const [Color(0xFF9F8CFF), Color(0xFF7D5DFF), Color(0xFFA08BFF)]
            : const [Color(0xFF7D62F5), Color(0xFF5D3CE2), Color(0xFF7E62F5)],
      ).createShader(ringRect);
    canvas.drawArc(ringRect, startAngle, sweepAngle, false, ringPaint);

    canvas.restore();
  }

  void _drawSparkles(Canvas canvas, Offset center, double radius) {
    final starPaint = Paint()..color = const Color(0xFF8C75FF);
    final softDotPaint = Paint()..color = const Color(0xAA7F68F5);

    _drawFourPointStar(
      canvas,
      center + Offset(-radius * 1.18, -radius * 1.08),
      radius * 0.14,
      starPaint,
    );
    _drawFourPointStar(
      canvas,
      center + Offset(radius * 1.18, -radius * 1.14),
      radius * 0.21,
      starPaint,
    );
    _drawFourPointStar(
      canvas,
      center + Offset(radius * 1.15, radius * 0.96),
      radius * 0.16,
      starPaint,
    );

    canvas.drawCircle(
      center + Offset(-radius * 1.44, -radius * 0.56),
      radius * 0.045,
      softDotPaint,
    );
    canvas.drawCircle(
      center + Offset(-radius * 1.05, radius * 1.08),
      radius * 0.055,
      softDotPaint,
    );
    canvas.drawCircle(
      center + Offset(radius * 1.56, -radius * 0.62),
      radius * 0.045,
      softDotPaint,
    );
    canvas.drawCircle(
      center + Offset(radius * 0.65, radius * 1.24),
      radius * 0.042,
      softDotPaint,
    );
  }

  void _drawFourPointStar(
    Canvas canvas,
    Offset center,
    double armLength,
    Paint paint,
  ) {
    final inner = armLength * 0.24;
    final path = Path()
      ..moveTo(center.dx, center.dy - armLength)
      ..quadraticBezierTo(
        center.dx + inner * 0.35,
        center.dy - inner * 0.35,
        center.dx + armLength,
        center.dy,
      )
      ..quadraticBezierTo(
        center.dx + inner * 0.35,
        center.dy + inner * 0.35,
        center.dx,
        center.dy + armLength,
      )
      ..quadraticBezierTo(
        center.dx - inner * 0.35,
        center.dy + inner * 0.35,
        center.dx - armLength,
        center.dy,
      )
      ..quadraticBezierTo(
        center.dx - inner * 0.35,
        center.dy - inner * 0.35,
        center.dx,
        center.dy - armLength,
      )
      ..close();
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
