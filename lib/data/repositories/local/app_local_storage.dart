import 'package:shared_preferences/shared_preferences.dart';

class AppLocalStorage {
  static const _onboardingKey = 'onboarding_completed';
  static const _paidKey = 'is_paid';
  static const _generationsCountKey = 'ai_generations_count';

  Future<bool> isOnboardingCompleted() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_onboardingKey) ?? false;
  }

  Future<void> completeOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_onboardingKey, true);
  }

  Future<bool> isPaid() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_paidKey) ?? false;
  }

  Future<void> setPaid(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_paidKey, value);
  }

  Future<int> getGenerationsCount() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_generationsCountKey) ?? 0;
  }

  Future<void> useGeneration() async {
    final prefs = await SharedPreferences.getInstance();
    final current = prefs.getInt(_generationsCountKey) ?? 0;
    await prefs.setInt(_generationsCountKey, current + 1);
  }
}