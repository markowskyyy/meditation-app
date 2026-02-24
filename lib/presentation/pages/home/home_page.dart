import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:meditation_app/core/background.dart';
import 'package:meditation_app/core/consts/design.dart';
import 'package:meditation_app/data/local_data/local_home.dart';
import 'package:meditation_app/gen/assets.gen.dart';
import 'package:meditation_app/presentation/pages/home/bottom_sheets/breathing_exercise_botoom_sheet.dart';
import 'package:meditation_app/presentation/pages/home/bottom_sheets/daily_routine_bottom_sheet.dart';
import 'package:meditation_app/presentation/pages/home/widgets/action_button.dart';
import 'package:meditation_app/presentation/pages/home/bottom_sheets/meditation_generation_bottom_sheet.dart';
import 'package:meditation_app/presentation/pages/home/widgets/recommended_sessions_widget.dart';
import 'package:meditation_app/presentation/providers/providers.dart';
import 'package:meditation_app/presentation/ui_kit/ui_kit.dart';
import 'package:meditation_app/presentation/view_models/home/home_viewmodel.dart';
import 'package:meditation_app/presentation/view_models/meditation/meditation_viewmodel.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {

  @override
  Widget build(BuildContext context) {
    final notifier = ref.read(homeViewModelProvider.notifier);
    final meditationVM = ref.watch(meditationViewModelProvider);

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
                              onTap: () => _openRoutineFlow(),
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
                                Text(
                                  notifier.todayFormatted,
                                  style: AppTextStyles.body
                                ),
                              ],
                            ),
                            const Gap(12),
                            if (meditationVM.value != null) TodayMeditationCard(
                              transitionFunc: () async {
                                final record = meditationVM.value!.meditationRecord;
                                context.go('/player', extra: record);
                              },
                              data: meditationVM.value!.meditationRecord,
                              deleteFunc: (String id) {  },
                            ),
                            if (meditationVM.value == null) Text(
                              "Create your first meditation",
                              style: AppTextStyles.body,
                            )
                          ],
                        ),
                      ),
                      const Gap(24),
                      Divider(height: 1, color: Colors.grey[350]),
                      const Gap(24),
                      RecommendedSessionsWidget(
                        list: breathingSessions,
                      ),
                      const Gap(82),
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
    ref.read(showBottomNavProvider.notifier).state = false;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      isDismissible: true,
      backgroundColor: Colors.black.withAlpha(55),
      builder: (context) => MeditationGenerationBottomSheet(),
    ).then((_) {
      ref.read(showBottomNavProvider.notifier).state = true;
    });
  }


  void _openBreathingFlow() {
    ref.read(showBottomNavProvider.notifier).state = false;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      isDismissible: true,
      backgroundColor: Colors.black.withAlpha(55),
      builder: (context) => BreathingExerciseBottomSheet(),
    ).then((_) {
      ref.read(showBottomNavProvider.notifier).state = true;
    });
  }

  void _openRoutineFlow() {
    ref.read(showBottomNavProvider.notifier).state = false;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      isDismissible: true,
      backgroundColor: Colors.black.withAlpha(55),
      builder: (context) => DailyRoutineBottomSheet(),
    ).then((_) {
      ref.read(showBottomNavProvider.notifier).state = true;
    });
  }
}



