import 'package:flutter/material.dart';
import 'package:meditation_app/core/consts/design.dart';
import 'package:meditation_app/domain/entities/onboarding_data.dart';

class OnboardingPageBody extends StatelessWidget {
  final OnboardingData data;

  const OnboardingPageBody({
    Key? key,
    required this.data,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            height: 256,
            width: 256,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(data.imagePath),
                fit: BoxFit.contain,
              ),
            ),
          ),

          SizedBox(height: 40),

          // Заголовок
          Text(
            data.title,
            style: AppTextStyles.headline300,
            textAlign: TextAlign.center,
          ),
          Text(
            data.subtitle,
            style: AppTextStyles.headline,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}