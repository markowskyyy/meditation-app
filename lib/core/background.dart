import 'package:flutter/material.dart';
import 'package:meditation_app/gen/assets.gen.dart';

class Background {
  static DecorationImage image = DecorationImage(
      image: AssetImage(Assets.images.onboarding.onboardingBackground.path),
      fit: BoxFit.fill
  );
}