import 'package:flutter/material.dart';
import 'package:meditation_app/core/background.dart';
import 'package:meditation_app/core/consts/design.dart';

class RoundedContainer extends StatelessWidget {
  final Widget child;
  final double roundedRadius;

  const RoundedContainer({
    super.key,
    required this.child,
    this.roundedRadius = 36,
  });

  @override
  Widget build(BuildContext context) {

    return Container(
      decoration: BoxDecoration(
        image: Background.image,
        color: AppColors.background,
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(roundedRadius),
          topLeft: Radius.circular(roundedRadius),
        ),
      ),
      child: child,
    );
  }
}