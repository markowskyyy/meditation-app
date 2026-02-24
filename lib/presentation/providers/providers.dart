import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meditation_app/data/repositories/local/app_local_storage.dart';
import 'package:meditation_app/data/repositories/remote/apphud_repository_impl.dart';
import 'package:meditation_app/domain/repositories/apphud_repository.dart';
import 'package:meditation_app/presentation/view_models/purchases/purchases_state.dart';
import 'package:meditation_app/presentation/view_models/purchases/purchases_viewmodel.dart';

final localStorageProvider = Provider<AppLocalStorage>((ref) {
  return AppLocalStorage();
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