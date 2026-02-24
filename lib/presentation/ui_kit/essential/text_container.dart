import 'package:flutter/material.dart';
import 'package:meditation_app/core/consts/design.dart';

class TextContainer extends StatelessWidget {
  final String text;
  const TextContainer({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      width: double.infinity,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Colors.white
      ),
      alignment: Alignment.center,
      child: Text(
        text,
        style: AppTextStyles.subtitle,
      ),
    );
  }
}
