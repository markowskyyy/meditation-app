import 'package:flutter/material.dart';
import 'package:meditation_app/core/consts/design.dart';

class BreathingCircle extends StatelessWidget {
  final String status;
  final int countdownValue;
  final String phase;

  const BreathingCircle({
    super.key,
    required this.status,
    required this.countdownValue,
    required this.phase,
  });

  @override
  Widget build(BuildContext context) {
    String displayText;
    if (status == 'countdown') {
      displayText = '$countdownValue';
    } else if (status == 'active') {
      displayText = phase;
    } else {
      displayText = 'Complete';
    }

    return Container(
      width: 200,
      height: 200,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.blue,
      ),
      child: Center(
        child: Text(
          displayText,
          style: const TextStyle(fontSize: 32, color: Colors.white),
        ),
      ),
    );
  }
}