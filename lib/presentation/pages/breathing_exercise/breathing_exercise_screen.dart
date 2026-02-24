import 'dart:async';
import 'package:flutter/material.dart';


class BreathingExerciseScreen extends StatefulWidget {
  final int totalSeconds;
  const BreathingExerciseScreen({super.key, this.totalSeconds = 600});

  @override
  State<BreathingExerciseScreen> createState() =>
      _BreathingExerciseScreenState();
}

class _BreathingExerciseScreenState extends State<BreathingExerciseScreen>
    with SingleTickerProviderStateMixin {
  String _status = 'countdown';
  int _countdownValue = 0;
  int _remainingSeconds = 0;
  late int _totalSeconds;
  String _phase = 'Inhale';

  Timer? _countdownTimer;
  Timer? _secondTimer;
  Timer? _phaseTimer;

  late final AnimationController _controller;

  final List<WaveParticle> _waves = [];
  static const double _maxRadius = 200;
  static const Duration _waveLife = Duration(seconds: 5);
  static const Duration _waveInterval = Duration(milliseconds: 1000);
  DateTime _lastWaveAdd = DateTime.now();

  @override
  void initState() {
    super.initState();
    _totalSeconds = widget.totalSeconds;

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )
      ..addListener(_updateWaves)
      ..repeat();

    _startCountdown();
  }

  void _updateWaves() {
    if (_status != 'active') return;

    final now = DateTime.now();

    // добавляем новую волну
    if (now.difference(_lastWaveAdd) >= _waveInterval) {
      _waves.add(WaveParticle(createdAt: now));
      _lastWaveAdd = now;
    }

    // обновляем и удаляем старые
    _waves.removeWhere((wave) {
      final age = now.difference(wave.createdAt);
      wave.progress =
          age.inMilliseconds / _waveLife.inMilliseconds;
      return age >= _waveLife;
    });
    setState(() {});
  }

  void _startCountdown() {
    _countdownTimer =
        Timer.periodic(const Duration(seconds: 1), (timer) {
          if (_countdownValue > 1) {
            setState(() => _countdownValue--);
          } else {
            timer.cancel();
            setState(() {
              _status = 'active';
              _remainingSeconds = _totalSeconds;
            });
            _startActive();
          }
        });
  }

  void _startActive() {
    _secondTimer =
        Timer.periodic(const Duration(seconds: 1), (timer) {
          if (_remainingSeconds > 0) {
            setState(() => _remainingSeconds--);
          }
        });

    _phaseTimer =
        Timer.periodic(const Duration(seconds: 7), (timer) {
          if (_status == 'active') {
            setState(() {
              _phase =
              _phase == 'Inhale' ? 'Exhale' : 'Inhale';
            });
          }
        });
  }

  @override
  void dispose() {
    _countdownTimer?.cancel();
    _secondTimer?.cancel();
    _phaseTimer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  String get _formattedTime {
    final m = _remainingSeconds ~/ 60;
    final s = _remainingSeconds % 60;
    return '$m:${s.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        fit: StackFit.expand,
        children: [
          if (_status == 'active')
            CustomPaint(
              painter: WavesPainter(
                waves: _waves,
                maxRadius: _maxRadius,
              ),
            ),
          Container(
            width: double.infinity,
            height: double.infinity,
            alignment: Alignment.center,
            child: _buildCircle(),
          ),
        ],
      ),
    );
  }

  Widget _buildCircle() {
    return Container(
      width: 200,
      height: 200,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: Color(0xFF2196F3),
      ),
      child: Center(
        child: Text(
          _status == 'countdown'
              ? '$_countdownValue'
              : _status == 'active'
              ? _phase
              : 'Complete',
          style: const TextStyle(
              fontSize: 32,
              color: Colors.white),
        ),
      ),
    );
  }

  Widget _buildTimer() {
    if (_status != 'active')
      return const SizedBox.shrink();

    return Text(
      _formattedTime,
      style: const TextStyle(
        fontSize: 48,
        fontWeight: FontWeight.w300,
        color: Colors.black54,
      ),
    );
  }
}

class WaveParticle {
  final DateTime createdAt;
  double progress = 0;
  WaveParticle({required this.createdAt});
}

class WavesPainter extends CustomPainter {
  final List<WaveParticle> waves;
  final double maxRadius;

  WavesPainter({
    required this.waves,
    required this.maxRadius,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);

    final paint = Paint()
      ..style = PaintingStyle.fill;

    for (final w in waves) {
      final radius = w.progress * maxRadius;
      final opacity = (1 - w.progress) * 0.7;

      paint.color = const Color(0xFF2196F3)
          .withOpacity(opacity);

      canvas.drawCircle(center, radius, paint);
    }
  }

  @override
  bool shouldRepaint(covariant WavesPainter oldDelegate) =>
      true;
}

