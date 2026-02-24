import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:meditation_app/core/consts/design.dart';
import 'package:meditation_app/domain/entities/meditation_settings.dart';
import 'package:meditation_app/gen/assets.gen.dart';
import 'package:meditation_app/presentation/pages/home/widgets/sheet_title.dart';
import 'package:meditation_app/presentation/ui_kit/ui_kit.dart';

class GenerateMeditationBody extends HookConsumerWidget {
  final Function(EditField) openEditPage;
  final MeditationSettings settings;
  final VoidCallback generateMeditation;
  const GenerateMeditationBody({
    super.key,
    required this.openEditPage,
    required this.settings,
    required this.generateMeditation
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isGenerating = useState<bool>(false);

    return Expanded(
      child: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
              image: AssetImage(Assets.images.meditation.generateMeditationBg.path),
              fit: BoxFit.fill
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              SheetTitle(title: "GENERATE MEDITATION"),
              Image.asset(Assets.images.meditation.meditationImage.path),
              Text(
                'Fill in the details below to \n generate a meditation',
                style: AppTextStyles.title,
                textAlign: TextAlign.center,
              ),
              const Gap(24),
              MeditationButton.goal(
                onTap: () => openEditPage(EditField.goal),
                value: settings.goal?.displayName,
              ),
              const Gap(8),
              MeditationButton.duration(
                onTap: () => openEditPage(EditField.duration),
                value: settings.duration?.displayName,
              ),
              const Gap(8),
              MeditationButton.voiceStyle(
                onTap: () => openEditPage(EditField.voiceStyle),
                value: settings.voiceStyle?.displayName,
              ),
              const Gap(8),
              MeditationButton.backgroundSound(
                onTap: () => openEditPage(EditField.backgroundSound),
                value: settings.backgroundSound?.displayName,
              ),
              Spacer(),
              NextPageBottomButton(
                text: "GENRATE",
                func: () async {
                  isGenerating.value = true;
                  generateMeditation();
                },
                isGenerating: isGenerating.value,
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