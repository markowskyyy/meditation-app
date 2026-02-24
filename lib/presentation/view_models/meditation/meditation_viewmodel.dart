import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:meditation_app/data/repositories/local/meditation_history_storage.dart';
import 'package:meditation_app/domain/entities/generated_meditation_record.dart';
import 'package:meditation_app/domain/entities/meditation_settings.dart';
import 'package:meditation_app/domain/usecases/generate_meditaton.dart';
import 'package:meditation_app/presentation/providers/providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'meditation_viewmodel.freezed.dart';
part 'meditation_viewmodel.g.dart';

@freezed
class MeditationState with _$MeditationState {
  const factory MeditationState({
    required GeneratedMeditationRecord meditationRecord,
  }) = _MeditationState;
}

@riverpod
class MeditationViewModel extends _$MeditationViewModel {
  late final GenerateMeditation _useCase;
  late final MeditationHistoryStorage _storage;

  @override
  Future<MeditationState> build() async {
    _useCase = ref.watch(musicRepositoryProvider);
    _storage = ref.watch(localStorageMeditationProvider);
    final history = await _storage.getHistory();
    final lastRecord = history.isNotEmpty ? history.first : null;
    return MeditationState(meditationRecord: lastRecord ?? GeneratedMeditationRecord.empty());
  }

  Future<void> generateMeditation ({required MeditationSettings settings}) async {
    if (!settings.isComplete) return;

    state = const AsyncValue.loading();

    final result = await AsyncValue.guard(() async {
      final musicUrl = await _useCase.call(params: settings);

      final history = await _storage.getHistory();
      if (history.isEmpty) throw Exception('Record not saved');
      return MeditationState(meditationRecord: history.first);
    });

    if (result.hasError) {
      state = AsyncValue.error(result.error!, result.stackTrace!);
    } else {
      state = AsyncValue.data(result.requireValue);
    }
  }


}