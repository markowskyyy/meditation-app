import 'package:meditation_app/core/usecase/usecase.dart';
import 'package:meditation_app/data/repositories/local/meditation_history_storage.dart';
import 'package:meditation_app/domain/entities/generated_meditation_record.dart';
import 'package:meditation_app/domain/entities/meditation_settings.dart';
import 'package:meditation_app/domain/repositories/ai_repository.dart';

class GenerateMeditation implements UseCase<String?, MeditationSettings> {
  final AiRepository _repository;
  final MeditationHistoryStorage _historyStorage;

  GenerateMeditation(this._repository, this._historyStorage);

  @override
  Future<String?> call({required MeditationSettings params}) async {

    final taskId = await _repository.generateMusic(prompt: '', lengthSeconds: 60);
    // сохранить

    String? musicUrl;
    if (taskId != null) {
      final musicUrl = await _repository.getMusicStatus(taskId: taskId);

      // Сохраняем в историю
      final record = GeneratedMeditationRecord(
        taskId: taskId,
        musicUrl: musicUrl,
        settings: params,
        createdAt: DateTime.now(),
      );
      await _historyStorage.saveRecord(record);
      return musicUrl;
    }
  }
}