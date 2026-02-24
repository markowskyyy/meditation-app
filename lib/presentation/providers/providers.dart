import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meditation_app/data/repositories/local/app_local_storage.dart';

final localStorageProvider = Provider<AppLocalStorage>((ref) {
  return AppLocalStorage();
});

final onboardingCompletedProvider = FutureProvider<bool>((ref) async {
  return ref.read(localStorageProvider).isOnboardingCompleted();
});

final isPaidProvider = FutureProvider<bool>((ref) async {
  return ref.read(localStorageProvider).isPaid();
});