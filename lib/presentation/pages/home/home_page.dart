import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:meditation_app/core/adHelper/ad_helper.dart';
import 'package:meditation_app/core/background.dart';
import 'package:meditation_app/core/consts/ai_limit_manager.dart';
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

  BannerAd? _bannerAd;
  bool _isBannerLoaded = false;

  @override
  void initState() {
    super.initState();
    // _bannerAd = BannerAd(
    //   adUnitId: AdHelper.bannerAdUnitId,
    //   request: const AdRequest(),
    //   size: AdSize.banner,
    //   listener: BannerAdListener(
    //     onAdLoaded: (ad) {
    //       setState(() {_isBannerLoaded = true;});
    //     },
    //     onAdFailedToLoad: (ad, error) {
    //       ad.dispose();
    //       debugPrint('BannerAd failed: $error');
    //     },
    //   ),
    // )..load();
  }

  @override
  void dispose() {
    _bannerAd?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final notifier = ref.read(homeViewModelProvider.notifier);
    final meditationVM = ref.watch(meditationViewModelProvider);
    final localStorage = ref.watch(localStorageProvider);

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
                              onTap: () async {
                                final countGenerations = await localStorage.getGenerationsCount();
                                final isPaid = await localStorage.isPaid();
                                final bool canOpenFlow = (countGenerations >= AILimitManager.defaultLimit || isPaid);
                                _openMeditationFlow(canOpenFlow: canOpenFlow);
                              },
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
                              onTap: () async {
                                final countGenerations = await localStorage.getGenerationsCount();
                                final isPaid = await localStorage.isPaid();
                                final bool canOpenFlow = (countGenerations >= AILimitManager.defaultLimit || isPaid);
                                _openRoutineFlow(canOpenFlow: canOpenFlow);
                              },
                            ),
                          ],
                        ),
                      ),
                      const Gap(8),
                      Divider(height: 1, color: Colors.grey[350]),
                      const Gap(24),
                      // if (_isBannerLoaded && _bannerAd != null)
                      //   SizedBox(
                      //     width: _bannerAd!.size.width.toDouble(),
                      //     height: _bannerAd!.size.height.toDouble(),
                      //     child: AdWidget(ad: _bannerAd!),
                      // ),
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
                            Text(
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

  void _openMeditationFlow({required bool canOpenFlow}) async {
    if (canOpenFlow) {
      context.go('/paywall');
    } else {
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

  void _openRoutineFlow({required bool canOpenFlow}) {
    if (canOpenFlow) {
      context.go('/paywall');
    } else {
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
}



