import 'package:flutter/material.dart';
import 'package:meditation_app/core/background.dart';
import 'package:meditation_app/core/consts/design.dart';
import 'package:meditation_app/presentation/pages/home/widgets/option_widget.dart';
import 'package:meditation_app/presentation/ui_kit/ui_kit.dart';

class HistoryPage extends StatelessWidget {
  const HistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
            image: Background.image,
            color: AppColors.background
        ),
        child: SingleChildScrollView(
          physics: ClampingScrollPhysics(),
          child: SafeArea(
            bottom: false,
            child: Column(
              children: [
                const Gap(24),
                Text("HISTORY", style: AppTextStyles.subtitle),
                const Gap(24),
                Container(
                  decoration: BoxDecoration(
                    image: Background.image,
                    color: AppColors.background,
                    borderRadius: BorderRadius.only(
                      topRight: Radius.circular(24),
                      topLeft: Radius.circular(24),
                    ),
                  ),
                  padding: EdgeInsets.only(top: 16, right: 16, left: 16),
                  child: Column(
                    children: [
                      Container(
                        height: 44,
                        padding: EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.all(
                              Radius.circular(22)
                          ),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: OptionWidget.history(
                                  text: "MEDITATIONS",
                                  isSelected: true,
                                  onTap: (){}
                              ),
                            ),
                            Expanded(
                              child: OptionWidget.history(
                                  text: "BREATHING",
                                  isSelected: false,
                                  onTap: (){}
                              ),
                            )
                          ],
                        ),
                      ),
                      const Gap(16),
                      ListView.separated(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemBuilder: (BuildContext context, int index) {
                          return TodayMeditationCard.history(
                            deleteFunc: (String id) {},
                          );
                        },
                        separatorBuilder: (_, __) => const Gap(8),
                        itemCount: 12,
            
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
