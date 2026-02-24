import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meditation_app/data/repositories/local/app_local_storage.dart';
import 'package:meditation_app/data/repositories/local/meditation_history_storage.dart';
import 'package:meditation_app/data/repositories/remote/apphud_repository_impl.dart';
import 'package:meditation_app/data/repositories/remote/openrouter_ai_repository.dart';
import 'package:meditation_app/domain/entities/generated_meditation_record.dart';
import 'package:meditation_app/domain/repositories/apphud_repository.dart';
import 'package:meditation_app/domain/usecases/generate_meditaton.dart';
import 'package:meditation_app/presentation/view_models/purchases/purchases_state.dart';
import 'package:meditation_app/presentation/view_models/purchases/purchases_viewmodel.dart';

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

final appHudRepositoryProvider = Provider<AppHudRepository>((ref) {
  final localStorage = ref.watch(localStorageProvider);
  return AppHudRepositoryIml(localStorage: localStorage);
});


final purchasesViewModelProvider = StateNotifierProvider<PurchasesViewModel, PurchasesState>((ref) {
  final appHud = ref.read(appHudRepositoryProvider);
  final localSub = ref.watch(isPaidProvider).maybeWhen(
    data: (v) => v,
    orElse: () => false,
  );
  return PurchasesViewModel(appHud, initialSubscribed: localSub);
});

final showBottomNavProvider = StateProvider<bool>((ref) => true);

final foodRepositoryProvider = Provider<GenerateMeditation>((ref) {
  final apiKey = dotenv.env['OPENROUTER_API_KEY']!;
  final aiRepo = OpenRouterAiRepository(apiKey: apiKey);
  final storage = ref.watch(localStorageMeditationProvider);

  return GenerateMeditation(
      repository: aiRepo,
      historyStorage: storage

  );
});

final meditationHistoryProvider = FutureProvider<List<GeneratedMeditationRecord>>((ref) async {
  final storage = ref.read(localStorageMeditationProvider);
  return storage.getHistory();
});