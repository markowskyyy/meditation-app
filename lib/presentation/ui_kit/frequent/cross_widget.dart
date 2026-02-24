import 'dart:ui';

import 'package:flutter/material.dart';

class CrossWidget extends StatelessWidget {
  final VoidCallback onTap;
  final double size;
  final bool isArrowButton;

  const CrossWidget({
    super.key,
    required this.onTap,
    this.size = 24.0,
    this.isArrowButton = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size * 1.5,
        height: size * 1.5,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(3),
              spreadRadius: 5,
              blurRadius: 5
            ),
          ],
          gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.grey[200]!,
                Colors.white
              ]
          ),
          border: Border.all(color: Colors.white, width: 1)
        ),
        alignment: Alignment.center,
        child: Icon(isArrowButton ? Icons.arrow_back_ios_outlined : Icons.close, color: Colors.grey)
      ),
    );
  }
}

class GlassCrossWidget extends StatelessWidget {
  final VoidCallback onTap;
  final double size;
  final Widget icon;

  const GlassCrossWidget({
    super.key,
    required this.onTap,
    required this.icon,
    this.size = 44,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: size,
        height: size,
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Glass background
            ClipOval(
              child: BackdropFilter(
                filter: ImageFilter.blur(sigmaX: 6, sigmaY: 6),
                child: Container(
                  width: size,
                  height: size,
                  color: Colors.white.withOpacity(0.12),
                ),
              ),
            ),

            // Gradient stroke (partial border)
            CustomPaint(
              size: Size(size, size),
              painter: _GlassBorderPainter(),
            ),

            // Icon (любой)
            SizedBox(
              width: size * 0.5,
              height: size * 0.5,
              child: Center(child: icon),
            ),
          ],
        ),
      ),
    );
  }
}
class _GlassBorderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;

    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.5
      ..shader = SweepGradient(
        startAngle: 0,
        endAngle: 3.14 * 1.8,
        colors: [
          Colors.transparent,
          Colors.white.withOpacity(0.8),
          Colors.transparent,
          Colors.white.withOpacity(0.6),
        ],
        stops: const [0.0, 0.25, 0.5, 0.75],
        transform: const GradientRotation(-3.14 / 4),
      ).createShader(rect);

    canvas.drawOval(
      Rect.fromLTWH(0.5, 0.5, size.width - 1, size.height - 1),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}