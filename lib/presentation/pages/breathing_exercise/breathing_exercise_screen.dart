import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:meditation_app/domain/entities/breathing_settings.dart';
import 'package:meditation_app/domain/entities/wave_particle.dart';
import 'package:meditation_app/gen/assets.gen.dart';
import 'package:meditation_app/presentation/pages/breathing_exercise/widgets/breathing_circle.dart';
import 'package:meditation_app/presentation/pages/breathing_exercise/widgets/breathing_timer.dart';
import 'package:meditation_app/presentation/pages/breathing_exercise/widgets/waves_painter.dart';
import 'package:meditation_app/presentation/ui_kit/frequent/cross_widget.dart';

class BreathingExerciseScreen extends StatefulWidget {
  final BreathingSettings settings;
  const BreathingExerciseScreen({super.key, required this.settings});


  @override
  State<BreathingExerciseScreen> createState() => _BreathingExerciseScreenState();
}

class _BreathingExerciseScreenState extends State<BreathingExerciseScreen>
    with SingleTickerProviderStateMixin {
  String _status = 'countdown';
  int _countdownValue = 3;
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
    _totalSeconds = widget.settings.duration?.seconds ?? 180;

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

    if (now.difference(_lastWaveAdd) >= _waveInterval) {
      _waves.add(WaveParticle(createdAt: now));
      _lastWaveAdd = now;
    }

    _waves.removeWhere((wave) {
      final age = now.difference(wave.createdAt);
      wave?.progress = age.inMilliseconds / _waveLife.inMilliseconds;
      return age >= _waveLife;
    });
    setState(() {});
  }

  void _startCountdown() {
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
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
    _secondTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingSeconds > 0) {
        setState(() => _remainingSeconds--);
      }
      if (_remainingSeconds == 0) {
        timer.cancel();
        _phaseTimer?.cancel();
        setState(() {
          _status = 'completed';
          _waves.clear();
        });
      }
    });

    _phaseTimer = Timer.periodic(const Duration(seconds: 5), (timer) {
      if (_status == 'active') {
        setState(() {
          _phase = _phase == 'Inhale' ? 'Exhale' : 'Inhale';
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(Assets.images.breathing.breathingCircleBg.path),
            fit: BoxFit.fill
          )
        ),
        child: Stack(
          fit: StackFit.expand,
          children: [
            if (_status == 'active')
              CustomPaint(
                painter: WavesPainter(
                  waves: _waves,
                  maxRadius: _maxRadius,
                ),
              ),
            Positioned(
              top: 56,
              left: 16,
              child: GlassCrossWidget(
                  onTap: () {
                    context.go('/');
                  },
                  icon: Icon(Icons.close)
              )
            ),
            Center(
              child: BreathingCircle(
                status: _status,
                countdownValue: _countdownValue,
                phase: _phase,
              ),
            ),
            Positioned(
              bottom: 50,
              left: 0,
              right: 0,
              child: Center(
                child: BreathingTimer(
                  remainingSeconds: _remainingSeconds,
                  isVisible: _status == 'active',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}