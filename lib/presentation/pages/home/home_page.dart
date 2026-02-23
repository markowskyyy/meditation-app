import 'package:flutter/material.dart';
import 'package:meditation_app/core/background.dart';
import 'package:meditation_app/core/consts/design.dart';
import 'package:meditation_app/gen/assets.gen.dart';
import 'package:meditation_app/presentation/pages/home/bottom_sheets/breathing_exercise_botoom_sheet.dart';
import 'package:meditation_app/presentation/pages/home/widgets/action_button.dart';
import 'package:meditation_app/presentation/pages/home/bottom_sheets/meditation_generation_bottom_sheet.dart';
import 'package:meditation_app/presentation/pages/home/widgets/recommended_sessions_widget.dart';
import 'package:meditation_app/presentation/ui_kit/ui_kit.dart';


class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          color: AppColors.background,
          image: Background.image
        ),
        child: SingleChildScrollView(
          physics: ClampingScrollPhysics(),
          child: SafeArea(
            child: Column(
              children: [
                Text('Hello', style: AppTextStyles.largeTitle),
                const Text(
                  'How are you \n feeling today?',
                  style: AppTextStyles.headline300,
                  textAlign: TextAlign.center,
                ),
                const Gap(36),
                RoundedContainer(
                  child: Column(
                    children: [
                      Padding(
                        padding: EdgeInsets.all(16),
                        child: Column(
                          children: [
                            ActionButton.upper(
                              label: 'GENERATE MEDITATION',
                              imagePath: Assets.icons.yoga03,
                              onTap: () => _openMeditationFlow(),
                            ),
                            const Gap(4),
                            ActionButton(
                              label: 'BREATHING EXERCISE',
                              imagePath: Assets.icons.yoga02,
                              onTap: () => _openBreathingFlow(),
                            ),
                            const Gap(4),
                            ActionButton.lower(
                              label: 'DAILY ROUTINE',
                              imagePath: Assets.icons.yogaMat,
                              onTap: () {},
                            ),
                          ],
                        ),
                      ),
                      const Gap(8),
                      Divider(height: 1, color: Colors.grey[350]),
                      const Gap(24),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  "Today's Meditation",
                                  style: AppTextStyles.subtitle
                                ),
                                const Text(
                                  'Sunday, 30 Nov',
                                  style: AppTextStyles.body
                                ),
                              ],
                            ),
                            const Gap(12),
                            TodayMeditationCard(
                              transitionFunc: () {

                              },
                            ),
                          ],
                        ),
                      ),
                      const Gap(24),
                      Divider(height: 1, color: Colors.grey[350]),
                      const Gap(24),
                      RecommendedSessionsWidget()
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _openMeditationFlow() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      isDismissible: true,
      backgroundColor: Colors.black.withAlpha(55),
      builder: (context) => MeditationGenerationBottomSheet(),
    );
  }

  void _openBreathingFlow() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      isDismissible: true,
      backgroundColor: Colors.black.withAlpha(55),
      builder: (context) => BreathingExerciseBotoomSheet(),
    );
  }
}



class MeditationSession {
  final String title;
  final String duration;
  final String category;
  final String imagePath;

  MeditationSession({
    required this.title,
    required this.duration,
    required this.category,
    required this.imagePath,
  });
}

List<MeditationSession> recommendedSessions = [
  MeditationSession(
    title: 'Morning Calm',
    duration: '5 MIN',
    category: 'MORNING',
    imagePath: 'assets/images/home/morning_calm.png',
  ),
  MeditationSession(
    title: 'Deep Sleep',
    duration: '10 MIN',
    category: 'SLEEP',
    imagePath: 'assets/images/home/deep_sleep.png',
  ),
  MeditationSession(
    title: 'Focus Flow',
    duration: '7 MIN',
    category: 'FOCUS',
    imagePath: 'assets/images/home/focus_flow.png',
  ),
];