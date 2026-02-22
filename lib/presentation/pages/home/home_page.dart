import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:meditation_app/core/background.dart';
import 'package:meditation_app/core/consts/design.dart';
import 'package:meditation_app/gen/assets.gen.dart';
import 'package:meditation_app/presentation/pages/home/widgets/action_button.dart';
import 'package:meditation_app/presentation/pages/home/widgets/breathing_card.dart';
import 'package:meditation_app/presentation/pages/home/widgets/option_widget.dart';
import 'package:meditation_app/presentation/ui_kit/frequent/today_meditation_card.dart';
import 'package:meditation_app/presentation/ui_kit/ui_kit.dart';


class HomePage extends StatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedFeelingIndex = 0;
  int selectedNavIndex = 0;

  final List<Map<String, dynamic>> navItems = const [
    {'icon': Icons.home_filled, 'label': 'Home'},
    {'icon': Icons.history, 'label': 'History'},
  ];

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
                Container(
                  decoration: BoxDecoration(
                    color: AppColors.background,
                    image: Background.image,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(36),
                      topRight: Radius.circular(36),
                    )
                  ),
                  child: Column(
                    children: [
                      Padding(
                        padding: EdgeInsets.all(16),
                        child: Column(
                          children: [
                            ActionButton.upper(
                              label: 'GENERATE MEDITATION',
                              imagePath: Assets.icons.yoga03,
                              onTap: () {},
                            ),
                            const Gap(4),
                            ActionButton(
                              label: 'BREATHING EXERCISE',
                              imagePath: Assets.icons.yoga02,
                              onTap: () {},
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
                                Text(
                                  'Sunday, 30 Nov',
                                  style: AppTextStyles.body
                                ),
                              ],
                            ),
                            const Gap(12),
                            TodayMeditationCard(
                              transitionFunc: () {},
                            ),
                        
                            // Recommended sessions list
                            // SizedBox(
                            //   height: 200,
                            //   child: ListView.builder(
                            //     scrollDirection: Axis.horizontal,
                            //     padding: const EdgeInsets.symmetric(horizontal: 20),
                            //     itemCount: recommendedSessions.length,
                            //     itemBuilder: (context, index) {
                            //       return RecommendedSessionCard(
                            //         session: recommendedSessions[index],
                            //         onTap: () {},
                            //       );
                            //     },
                            //   ),
                            // ),
                          ],
                        ),
                      ),
                      const Gap(24),
                      Divider(height: 1, color: Colors.grey[350]),
                      const Gap(24),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16.0),
                            child: Text(
                              'Recommended Sessions',
                              style: AppTextStyles.subtitle
                            ),
                          ),
                          const Gap(12),
                          SizedBox(
                            height: 36,
                            child: ListView.separated(
                              scrollDirection: Axis.horizontal,
                              shrinkWrap: true,
                              itemBuilder: (BuildContext context, int index) {
                                return Padding(
                                  padding: EdgeInsets.only(left: index == 0 ? 16 : 0),
                                  child: OptionWidget(
                                      text: "SRESS & ANXIETY",
                                      isSelected: false,
                                      onTap: () {}
                                  ),
                                );
                              },
                              separatorBuilder: (BuildContext context, int index) {
                                return Gap(12);
                              },
                              itemCount: 3,
                            ),
                          ),
                          const Gap(16),
                          SizedBox(
                            height: 256,
                            child: ListView.separated(
                                shrinkWrap: true,
                                scrollDirection: Axis.horizontal,
                                itemBuilder: (BuildContext context, int index) {
                                  return Padding(
                                    padding: EdgeInsets.only(left: index == 0 ? 16 : 0),
                                    child: BreathingCard(),
                                  );
                                },
                                separatorBuilder: (BuildContext context, int index) => Gap(12),
                                itemCount: 3,
                            ),
                          )
                        ],
                      ),

                      // SizedBox(height: 200),
                      //
                      // // Bottom Navigation
                      // Container(
                      //   padding: const EdgeInsets.symmetric(vertical: 12),
                      //   decoration: BoxDecoration(
                      //     border: Border(
                      //       top: BorderSide(
                      //         color: Colors.black.withOpacity(0.1),
                      //         width: 1,
                      //       ),
                      //     ),
                      //   ),
                      //   child: Row(
                      //     mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      //     children: List.generate(
                      //       navItems.length,
                      //         (index) => GestureDetector(
                      //         onTap: () {
                      //           setState(() {
                      //             selectedNavIndex = index;
                      //           });
                      //         },
                      //         child: Column(
                      //           mainAxisSize: MainAxisSize.min,
                      //           children: [
                      //             Icon(
                      //               navItems[index]['icon'],
                      //               color: selectedNavIndex == index
                      //                   ? Colors.black
                      //                   : Colors.black.withOpacity(0.4),
                      //               size: 24,
                      //             ),
                      //             const SizedBox(height: 4),
                      //             Text(
                      //               navItems[index]['label'],
                      //               style: TextStyle(
                      //                 color: selectedNavIndex == index
                      //                     ? Colors.black
                      //                     : Colors.black.withOpacity(0.4),
                      //                 fontSize: 12,
                      //                 fontWeight: selectedNavIndex == index
                      //                     ? FontWeight.w600
                      //                     : FontWeight.normal,
                      //               ),
                      //             ),
                      //           ],
                      //         ),
                      //       ),
                      //     ),
                      //   ),
                      // ),
                      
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