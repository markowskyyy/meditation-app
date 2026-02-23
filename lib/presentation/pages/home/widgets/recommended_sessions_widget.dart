import 'package:flutter/material.dart';
import 'package:meditation_app/core/consts/design.dart';
import 'package:meditation_app/presentation/pages/home/widgets/breathing_card.dart';
import 'package:meditation_app/presentation/pages/home/widgets/option_widget.dart';
import 'package:meditation_app/presentation/ui_kit/ui_kit.dart';

class RecommendedSessionsWidget extends StatefulWidget {
  const RecommendedSessionsWidget({super.key});

  @override
  State<RecommendedSessionsWidget> createState() => _RecommendedSessionsWidgetState();
}

class _RecommendedSessionsWidgetState extends State<RecommendedSessionsWidget> {
  @override
  Widget build(BuildContext context) {
    return Column(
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
                    onTap: () {

                    }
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
    );
  }
}
