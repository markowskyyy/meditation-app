import 'package:meditation_app/domain/entities/onboarding_data.dart';

List<OnboardingData> onboardingPages = List.generate(4, (index) {
  return OnboardingData(
    title: titles[index],
    subtitle: subtitles[index],
    imagePath: 'assets/images/onboarding/onboarding_${index + 1}.png',
  );
});

const List<String> titles = [
  "Relax & Focus",
  "AI Creates",
  "Listen & Follow",
  "Track Your",
];

const List<String> subtitles = [
  "With AI Meditation",
  "Sessions for Your Mood",
  "AI Guidance",
  "Mindfulness & Progress",
];
