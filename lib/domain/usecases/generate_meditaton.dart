import 'package:meditation_app/core/usecase/usecase.dart';
import 'package:meditation_app/data/repositories/local/meditation_history_storage.dart';
import 'package:meditation_app/domain/entities/generated_meditation_record.dart';
import 'package:meditation_app/domain/entities/meditation_settings.dart';
import 'package:meditation_app/domain/repositories/ai_repository.dart';

class GenerateMeditation implements UseCase<String?, MeditationSettings> {
  final AiRepository repository;
  final MeditationHistoryStorage historyStorage;

  GenerateMeditation({required this.repository, required this.historyStorage});

  @override
  Future<String?> call({required MeditationSettings params}) async {

    // final taskId = await repository.generateMusic(
    //     prompt: buildPromptFromSettings(params),
    //     lengthSeconds: 60
    // );
    final taskId = '9142700d-0707-441e-abe8-a0ca45cf1e1e';

    String? musicUrl;
    if (taskId != null) {
      final musicUrl = await repository.getMusicStatus(taskId: taskId);

      // Сохраняем в историю
      final record = GeneratedMeditationRecord(
        taskId: taskId,
        musicUrl: musicUrl,
        settings: params,
        createdAt: DateTime.now(),
      );
      await historyStorage.saveRecord(record);
      return musicUrl;
    }
  }
}

// Функция для получения секунд из DurationOption
int durationToSeconds(DurationOption duration) {
  switch (duration) {
    case DurationOption.min5:
      return 300;
    case DurationOption.min10:
      return 600;
    case DurationOption.min15:
      return 900;
  }
}

// Функция для генерации промпта
String buildPromptFromSettings(MeditationSettings settings) {
  final goal = settings.goal;
  final voice = settings.voiceStyle;
  final bgSound = settings.backgroundSound;

  // Описание цели
  String goalText = switch (goal) {
    MeditationGoal.reduceStress => 'reducing stress and promoting relaxation',
    MeditationGoal.improveSleep => 'improving sleep and inducing deep rest',
    MeditationGoal.increaseFocus => 'increasing focus and concentration',
    MeditationGoal.boostEnergy => 'boosting energy and vitality',
    MeditationGoal.calmAnxiety => 'calming anxiety and soothing the mind',
    null => 'meditation'
  };

  // Стиль голоса (влияет на характер музыки)
  String voiceText = switch (voice) {
    VoiceStyle.soft => 'soft, gentle, and tranquil',
    VoiceStyle.neutral => 'neutral, balanced, and peaceful',
    VoiceStyle.deep => 'deep, resonant, and grounding',
    null => 'calm'
  };

  // Фоновый звук (добавляем, если не "none")
  String bgText = switch (bgSound) {
    BackgroundSound.nature => 'accompanied by gentle nature sounds like birds and forest ambiance',
    BackgroundSound.ambientMusic => 'with soft ambient music in the background',
    BackgroundSound.rain => 'blended with soothing rain sounds',
    BackgroundSound.none => '',
    null => ''
  };

  // Длительность (не вставляем в промпт, она передаётся отдельным параметром)

  // Собираем промпт
  String prompt = 'Meditation music for $goalText. '
      'The music should be $voiceText, without any vocals or lyrics. '
      '${bgText.isNotEmpty ? bgText : ''} '
      'The overall atmosphere should be peaceful, calm, and suitable for meditation. '
      'No sudden changes, smooth transitions.';

  // Очищаем от лишних пробелов
  return prompt.replaceAll(RegExp(r'\s+'), ' ').trim();
}