import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:intl/intl.dart';
import 'package:meditation_app/data/repositories/local/meditation_history_storage.dart';
import 'package:meditation_app/domain/entities/breathing_settings.dart';
import 'package:meditation_app/domain/entities/generated_meditation_record.dart';
import 'package:meditation_app/domain/entities/meditation_settings.dart';
import 'package:meditation_app/domain/usecases/generate_meditaton.dart';
import 'package:meditation_app/presentation/providers/providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'home_viewmodel.freezed.dart';
part 'home_viewmodel.g.dart';

@freezed
class HomeState with _$HomeState {
  const factory HomeState({
    @Default([]) List<BreathingSettings> breathingSessions,
  }) = _HomeState;
}

@riverpod
class HomeViewModel extends _$HomeViewModel {
  // late final GenerateHome _useCase;
  // late final HomeHistoryStorage _storage;

  @override
  Future<HomeState> build() async {
    return HomeState();
  }

  String todayFormatted() {
    final now = DateTime.now();
    return DateFormat('EEEE, d MMM', 'en_US').format(now);
  }

}