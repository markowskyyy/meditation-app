import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:meditation_app/core/consts/design.dart';
import 'package:meditation_app/domain/entities/breathing_settings.dart';
import 'package:meditation_app/domain/entities/generated_meditation_record.dart';
import 'package:meditation_app/gen/assets.gen.dart';
import 'package:meditation_app/presentation/pages/home/widgets/sheet_title.dart';
import 'package:meditation_app/presentation/ui_kit/essential/text_container.dart';
import 'package:meditation_app/presentation/ui_kit/frequent/dotted_border_widget.dart';
import 'package:meditation_app/presentation/ui_kit/frequent/relax_text_button_widget.dart';
import 'package:meditation_app/presentation/ui_kit/ui_kit.dart';

class TasksDailyRoutineBody extends StatelessWidget {
  final GeneratedMeditationRecord? lastMeditation;
  const TasksDailyRoutineBody({
    super.key,
    required this.lastMeditation,
  });

  @override
  Widget build(BuildContext context) {
    final record = lastMeditation ?? GeneratedMeditationRecord.empty();


    return Expanded(
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.vertical(top: Radius.circular(36)),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              SheetTitle(title: "ROUTINE"),
              Spacer(),
              DottedBorderColumn(
                children: [
                  TextContainer(text: 'Morning meditation'),
                  const Gap(12),
                  TodayMeditationCard(
                    transitionFunc: () => context.go('/player', extra: lastMeditation),
                    data: record,
                    deleteFunc: (String id) {  },
                  ),
                ],
              ),
              const Gap(24),
              DottedBorderColumn(
                children: [
                  TextContainer(text: 'Afternoon breathing'),
                  const Gap(12),
                  RelaxTextButtonWidget(),
                ]
              ),
              const Gap(24),
              DottedBorderColumn(
                  children: [
                    TextContainer(text: 'Evening relaxation'),
                    const Gap(12),
                    TodayMeditationCard(
                      transitionFunc: () => context.go('/player', extra: lastMeditation),
                      data: record,
                      deleteFunc: (String id) {  },
                    ),
                  ]
              ),
              Spacer(),
              NextPageBottomButton(
                text: "START",
                func: () {
                  Navigator.of(context).pop();
                },
                enabled: true,
              ),
              const Gap(48),
            ],
          ),
        ),
      ),
    );
  }
}