import 'package:flutter/material.dart';

class BreathingTimer extends StatelessWidget {
  final int remainingSeconds;
  final bool isVisible;

  const BreathingTimer({
    super.key,
    required this.remainingSeconds,
    this.isVisible = true,
  });

  String get _formattedTime {
    final m = remainingSeconds ~/ 60;
    final s = remainingSeconds % 60;
    return '$m:${s.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    if (!isVisible) return const SizedBox.shrink();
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