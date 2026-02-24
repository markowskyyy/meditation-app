import 'package:flutter/material.dart';
import 'package:meditation_app/core/consts/design.dart';
import 'package:meditation_app/domain/entities/breathing_settings.dart';
import 'package:meditation_app/gen/assets.gen.dart';
import 'package:meditation_app/presentation/pages/home/widgets/sheet_title.dart';
import 'package:meditation_app/presentation/ui_kit/ui_kit.dart';

class GenerateBreathingBody extends StatelessWidget {
  final Function(BreathingEditField) openEditPage;
  final BreathingSettings settings;
  final VoidCallback generateMeditation;
  const GenerateBreathingBody({
    super.key,
    required this.openEditPage,
    required this.settings,
    required this.generateMeditation
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
              image: AssetImage(Assets.images.breathing.breathingBg.path),
              fit: BoxFit.cover
          ),
          borderRadius: BorderRadius.vertical(top: Radius.circular(36)),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              SheetTitle(title: "BREATHING EXERCISE"),
              Image.asset(Assets.images.breathing.breathingImage.path),
              Text(
                'Fill in the details below to \n generate a meditation',
                style: AppTextStyles.title,
                textAlign: TextAlign.center,
              ),
              const Gap(24),
              MeditationButton.moodCheckIn(
                onTap: () => openEditPage(BreathingEditField.mood),
                value: settings.mood?.displayName,
              ),
              const Gap(8),
              MeditationButton.duration(
                onTap: () => openEditPage(BreathingEditField.duration),
                value: settings.duration?.displayName,
              ),
              Spacer(),
              NextPageBottomButton(
                text: "START SESSION",
                func: generateMeditation,
                enabled: settings.isComplete,
              ),
              const Gap(36),
            ],
          ),
        ),
      ),
    );
  }
}