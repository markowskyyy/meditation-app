import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:meditation_app/core/consts/design.dart';
import 'package:meditation_app/presentation/ui_kit/ui_kit.dart';

class ActionButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  final double topBorderRadius;
  final double bottomBorderRadius;
  final String imagePath;

  const ActionButton({
    super.key,
    required this.label,
    required this.onTap,
    required this.imagePath,
    this.topBorderRadius = 12.0,
    this.bottomBorderRadius = 12.0,
  });

  factory ActionButton.upper({
      required String label,
      required VoidCallback onTap,
      required String imagePath,
  }) {
    return ActionButton(
      label: label,
      onTap: onTap,
      imagePath: imagePath,
      topBorderRadius: 28.0,
      bottomBorderRadius: 12.0,
    );
  }

  factory ActionButton.lower({
    required String label,
    required VoidCallback onTap,
    required String imagePath,
  }) {
    return ActionButton(
      label: label,
      onTap: onTap,
      imagePath: imagePath,
      topBorderRadius: 12.0,
      bottomBorderRadius: 28.0,
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 56,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(topBorderRadius),
            topRight: Radius.circular(topBorderRadius),
            bottomLeft: Radius.circular(bottomBorderRadius),
            bottomRight: Radius.circular(bottomBorderRadius),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              height: 24,
              width: 24,
              margin: EdgeInsets.only(left: 24),
              child: SvgPicture.asset(imagePath)
            ),
            Text(
              label,
              textAlign: TextAlign.center,
              style: AppTextStyles.subtitle,
            ),
            Gap(24),
          ],
        ),
      ),
    );
  }
}