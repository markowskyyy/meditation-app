import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meditation_app/data/repositories/local/app_local_storage.dart';
import 'package:meditation_app/data/repositories/local/meditation_history_storage.dart';
import 'package:meditation_app/data/repositories/remote/apphud_repository_impl.dart';
import 'package:meditation_app/data/repositories/remote/openrouter_ai_repository.dart';
import 'package:meditation_app/domain/entities/daily_routine.dart';
import 'package:meditation_app/domain/entities/generated_meditation_record.dart';
import 'package:meditation_app/domain/entities/meditation_settings.dart';
import 'package:meditation_app/domain/repositories/ai_routine_repository.dart';
import 'package:meditation_app/domain/repositories/apphud_repository.dart';
import 'package:meditation_app/domain/usecases/generate_meditaton.dart';
import 'package:meditation_app/domain/usecases/generate_routine.dart';
import 'package:meditation_app/presentation/providers/analytic_providers.dart';
import 'package:meditation_app/presentation/view_models/meditation/meditation_viewmodel.dart';
import 'package:meditation_app/presentation/view_models/purchases/purchases_state.dart';
import 'package:meditation_app/presentation/view_models/purchases/purchases_viewmodel.dart';

// local

final localStorageProvider = Provider<AppLocalStorage>((ref) {
  return AppLocalStorage();
});

final localStorageMeditationProvider = Provider<MeditationHistoryStorage>((ref) {
  return MeditationHistoryStorage();
});

final onboardingCompletedProvider = FutureProvider<bool>((ref) async {
  return ref.read(localStorageProvider).isOnboardingCompleted();
});

final isPaidProvider = FutureProvider<bool>((ref) async {
  return ref.read(localStorageProvider).isPaid();
});

final meditationHistoryProvider = FutureProvider<List<GeneratedMeditationRecord>>((ref) async {
  final storage = ref.read(localStorageMeditationProvider);
  return storage.getHistory();
});


// Repository

final appHudRepositoryProvider = Provider<AppHudRepository>((ref) {
  final localStorage = ref.watch(localStorageProvider);
  final analytics = ref.watch(analyticsHubProvider);
  return AppHudRepositoryIml(localStorage: localStorage, analytics: analytics);
});

final aiRepositoryProvider = Provider<AiRepositoryRoutine>((ref) {
  final apiKey = dotenv.env['OPENROUTER_API_KEY_DEEPSEEK']!;
  final analytics = ref.watch(analyticsHubProvider);
  return OpenRouterAiRepository(apiKey: apiKey, analytics: analytics);
});

final audioRepositoryProvider = Provider<OpenRouterAiRepository>((ref) {
  final apiKey = dotenv.env['OPENROUTER_API_KEY']!;
  final analytics = ref.watch(analyticsHubProvider);
  return OpenRouterAiRepository(apiKey: apiKey, analytics: analytics);
});


final musicRepositoryProvider = Provider<GenerateMeditation>((ref) {
  final apiKey = dotenv.env['OPENROUTER_API_KEY']!;
  final analytics = ref.watch(analyticsHubProvider);
  final aiRepo = OpenRouterAiRepository(apiKey: apiKey, analytics: analytics);
  final storage = ref.watch(localStorageMeditationProvider);

  return GenerateMeditation(
      repository: aiRepo,
      historyStorage: storage

  );
});

// View models

final purchasesViewModelProvider = StateNotifierProvider<PurchasesViewModel, PurchasesState>((ref) {
  final appHud = ref.read(appHudRepositoryProvider);
  final localSub = ref.watch(isPaidProvider).maybeWhen(
    data: (v) => v,
    orElse: () => false,
  );
  return PurchasesViewModel(appHud, initialSubscribed: localSub);
});

final showBottomNavProvider = StateProvider<bool>((ref) => true);



// Routine


final generateRoutineProvider = Provider<GenerateRoutine>((ref) {
  return GenerateRoutine(repository: ref.read(aiRepositoryProvider));
});

class RoutineNotifier extends AsyncNotifier<DailyRoutine?> {
  @override
  Future<DailyRoutine?> build() async => null;

  Future<void> generateRoutine() async {
    state = const AsyncValue.loading();
    final useCase = ref.read(generateRoutineProvider);
    final settings = ref.watch(meditationViewModelProvider).value?.meditationRecord.settings ?? MeditationSettings();
    state = await AsyncValue.guard(() => useCase.call(params: settings));
  }
}

final routineProvider = AsyncNotifierProvider<RoutineNotifier, DailyRoutine?>(() {
  return RoutineNotifier();
});


