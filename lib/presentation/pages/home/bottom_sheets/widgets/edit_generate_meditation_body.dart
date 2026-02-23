import 'package:flutter/material.dart';
import 'package:meditation_app/core/consts/design.dart';
import 'package:meditation_app/domain/entities/breathing_settings.dart';
import 'package:meditation_app/domain/entities/meditation_settings.dart';
import 'package:meditation_app/presentation/pages/home/widgets/sheet_title.dart';

class EditSettingsBody<T extends Enum> extends StatelessWidget {
  final String title;
  final List<T> options;
  final ValueChanged<T> onSelected;
  final VoidCallback backFunc;

  const EditSettingsBody({
    super.key,
    required this.title,
    required this.options,
    required this.onSelected,
    required this.backFunc,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.background,
          borderRadius: BorderRadius.circular(36),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            children: [
              SheetTitle.edit(title: title, backFunc: backFunc),
              Spacer(),
              ...List.generate(
                options.length, (index) {
                final option = options[index];
                return GestureDetector(
                  onTap: () => onSelected(option),
                  child: Container(
                    height: 56,
                    width: double.infinity,
                    alignment: Alignment.center,
                    margin: EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(28),
                        color: Colors.white
                    ),
                    child: Text(
                        _displayName(option),
                        style: AppTextStyles.subtitle
                    ),
                  ),
                );
              },
              ),
              Spacer(),
            ],
          ),
        ),
      ),
    );
  }

  String _displayName(Enum e) {
    if (e is MeditationGoal) return e.displayName;
    if (e is DurationOption) return e.displayName;
    if (e is VoiceStyle) return e.displayName;
    if (e is BackgroundSound) return e.displayName;
    return e.name;
  }
}

Widget buildEditPage({
  required EditField field,
  required MeditationSettings settings,
  required ValueChanged<MeditationSettings> onUpdate,
  required VoidCallback backFunc,
}) {
  switch (field) {
    case EditField.goal:
      return EditSettingsBody<MeditationGoal>(
        title: 'MEDITATION GOAL',
        options: MeditationGoal.values,
        onSelected: (value) {
          onUpdate(settings.copyWith(goal: value));
        },
        backFunc: backFunc,
      );
    case EditField.duration:
      return EditSettingsBody<DurationOption>(
        title: 'DURATION',
        options: DurationOption.values,
        onSelected: (value) {
          onUpdate(settings.copyWith(duration: value));
        },
        backFunc: backFunc,
      );
    case EditField.voiceStyle:
      return EditSettingsBody<VoiceStyle>(
        title: 'VOICE STYLE',
        options: VoiceStyle.values,
        onSelected: (value) {
          onUpdate(settings.copyWith(voiceStyle: value));
        },
        backFunc: backFunc,
      );
    case EditField.backgroundSound:
      return EditSettingsBody<BackgroundSound>(
        title: 'BACKGROUND SOUND',
        options: BackgroundSound.values,
        onSelected: (value) {
          onUpdate(settings.copyWith(backgroundSound: value));
        },
        backFunc: backFunc,
      );
  }
}

Widget buildBreathingEditPage({
  required BreathingEditField field,
  required BreathingSettings settings,
  required ValueChanged<BreathingSettings> onUpdate,
  required VoidCallback backFunc,
}) {
  switch (field) {
    case BreathingEditField.mood:
      return EditSettingsBody<Mood>(
        title: 'MEDITATION GOAL',
        options: Mood.values,
        onSelected: (value) {
          onUpdate(settings.copyWith(mood: value));
        },
        backFunc: backFunc,
      );
    case BreathingEditField.duration:
      return EditSettingsBody<BreathingDuration>(
        title: 'DURATION',
        options: BreathingDuration.values,
        onSelected: (value) {
          onUpdate(settings.copyWith(duration: value));
        },
        backFunc: backFunc,
      );
  }
}