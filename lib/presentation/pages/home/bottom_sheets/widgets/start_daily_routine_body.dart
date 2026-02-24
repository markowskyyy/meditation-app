import 'package:flutter/material.dart';
import 'package:meditation_app/core/consts/design.dart';
import 'package:meditation_app/domain/entities/breathing_settings.dart';
import 'package:meditation_app/gen/assets.gen.dart';
import 'package:meditation_app/presentation/pages/home/widgets/sheet_title.dart';
import 'package:meditation_app/presentation/ui_kit/ui_kit.dart';

class StartDailyRoutineBody extends StatelessWidget {
  final VoidCallback changePage;
  const StartDailyRoutineBody({
    super.key, required this.changePage,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
              image: AssetImage(Assets.images.dailyRoutine.routineBg.path),
              fit: BoxFit.cover,
          ),
          borderRadius: BorderRadius.vertical(top: Radius.circular(36)),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              SheetTitle(title: "DAILY ROUTINE"),
              Image.asset(Assets.images.dailyRoutine.routineImage.path),
              Spacer(),
              Text(
                'Daily Routine helps you maintain\n balance throughout the day. Here you\n can generate a personalised practice\n — from morning meditation to\n evening relaxation.',
                style: AppTextStyles.subtitle,
                textAlign: TextAlign.center,
              ),
              Spacer(),
              NextPageBottomButton(
                text: "START SESSION",
                func: changePage,
                enabled: true,
              ),
              const Gap(36),
            ],
          ),
        ),
      ),
    );
  }
}