import 'package:meditation_app/domain/entities/breathing_settings.dart';

extension BreathingSettingsSorting on List<BreathingSettings> {

  List<BreathingSettings> sortedByMood() {
    final copy = [...this];
    copy.sort((a, b) {
      final aMood = a.mood;
      final bMood = b.mood;

      if (aMood == null && bMood == null) return 0;
      if (aMood == null) return 1;
      if (bMood == null) return -1;

      return moodOrder[aMood]!.compareTo(moodOrder[bMood]!);
    });

    return copy;
  }

  List<BreathingSettings> filterByMood(Mood mood) {
    return where((e) => e.mood == mood).toList();
  }
}

const moodOrder = {
  Mood.stressed: 0,
  Mood.anxious: 1,
  Mood.neutral: 2,
  Mood.calm: 3,
};