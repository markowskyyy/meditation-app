
class BreathingSettings {
  final Mood? mood;
  final BreathingDuration? duration;

  const BreathingSettings({this.mood, this.duration});

  BreathingSettings copyWith({Mood? mood, BreathingDuration? duration}) {
    return BreathingSettings(
      mood: mood ?? this.mood,
      duration: duration ?? this.duration,
    );
  }

  bool get isComplete => mood != null && duration != null;
}

enum Mood {
  calm,
  neutral,
  stressed,
  anxious,
}

extension MoodExtension on Mood {
  String get displayName {
    switch (this) {
      case Mood.calm:
        return 'Calm';
      case Mood.neutral:
        return 'Neutral';
      case Mood.stressed:
        return 'Stressed';
      case Mood.anxious:
        return 'Anxious';
    }
  }
}

enum BreathingDuration {
  min1,
  min5,
  min10,
}

extension BreathingDurationExtension on BreathingDuration {
  String get displayName {
    switch (this) {
      case BreathingDuration.min1:
        return '1 min';
      case BreathingDuration.min5:
        return '5 min';
      case BreathingDuration.min10:
        return '10 min';
    }
  }

  int get seconds {
    switch (this) {
      case BreathingDuration.min1:
        return 60;
      case BreathingDuration.min5:
        return 300;
      case BreathingDuration.min10:
        return 600;
    }
  }
}

enum BreathingEditField { mood, duration }