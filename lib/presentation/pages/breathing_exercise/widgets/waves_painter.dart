import 'package:flutter/material.dart';
import 'package:meditation_app/domain/entities/wave_particle.dart';


class WavesPainter extends CustomPainter {
  final List<WaveParticle> waves;
  final double maxRadius;

  WavesPainter({required this.waves, required this.maxRadius});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final paint = Paint()..style = PaintingStyle.fill;

    for (final w in waves) {
      final radius = w.progress * maxRadius;
      final opacity = (1 - w.progress) * 0.7;
      paint.color = const Color(0xFF2196F3).withOpacity(opacity);
      canvas.drawCircle(center, radius, paint);
    }
  }

  @override
  bool shouldRepaint(covariant WavesPainter oldDelegate) => true;
}