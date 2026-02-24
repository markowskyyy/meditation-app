
class MeditationSettings {
  final MeditationGoal? goal;
  final DurationOption? duration;
  final VoiceStyle? voiceStyle;
  final BackgroundSound? backgroundSound;

  const MeditationSettings({
    this.goal,
    this.duration,
    this.voiceStyle,
    this.backgroundSound,
  });

  MeditationSettings copyWith({
    MeditationGoal? goal,
    DurationOption? duration,
    VoiceStyle? voiceStyle,
    BackgroundSound? backgroundSound,
  }) {
    return MeditationSettings(
      goal: goal ?? this.goal,
      duration: duration ?? this.duration,
      voiceStyle: voiceStyle ?? this.voiceStyle,
      backgroundSound: backgroundSound ?? this.backgroundSound,
    );
  }

  // Проверка, все ли настройки выбраны
  bool get isComplete =>
      goal != null &&
          duration != null &&
          voiceStyle != null &&
          backgroundSound != null;

  Map<String, dynamic> toJson() {
    return {
      'goal': goal?.toJson(),
      'duration': duration?.toJson(),
      'voiceStyle': voiceStyle?.toJson(),
      'backgroundSound': backgroundSound?.toJson(),
    };
  }

  factory MeditationSettings.fromJson(Map<String, dynamic> map) {
    return MeditationSettings(
      goal: MeditationGoalExtension.fromJson(map['goal'] as String?),
      duration: DurationOptionExtension.fromJson(map['duration'] as String?),
      voiceStyle: VoiceStyleExtension.fromJson(map['voiceStyle'] as String?),
      backgroundSound: BackgroundSoundExtension.fromJson(map['backgroundSound'] as String?),
    );
  }

  String get buildMeditationDescription {
    if (!isComplete) return 'Personal meditation session';

    final goal = this.goal!.displayName;
    final duration = this.duration!.displayName;
    final voice = this.voiceStyle!.displayName.toLowerCase();
    final sound = this.backgroundSound!.displayName.toLowerCase();

    // выбираем 4–5 слов
    return '$goal / $duration / $voice voice';
  }
}

enum MeditationGoal {
  reduceStress,
  improveSleep,
  increaseFocus,
  boostEnergy,
  calmAnxiety,
}

extension MeditationGoalExtension on MeditationGoal {
  String get displayName {
    switch (this) {
      case MeditationGoal.reduceStress:
        return 'Reduce stress';
      case MeditationGoal.improveSleep:
        return 'Improve sleep';
      case MeditationGoal.increaseFocus:
        return 'Increase focus';
      case MeditationGoal.boostEnergy:
        return 'Boost energy';
      case MeditationGoal.calmAnxiety:
        return 'Calm anxiety';
    }
  }

  // Для сериализации в JSON (сохраняем имя enum'а)
  String toJson() => name;

  // Для десериализации из JSON
  static MeditationGoal? fromJson(String? value) {
    if (value == null) return null;
    return MeditationGoal.values.firstWhere(
          (e) => e.name == value,
      orElse: () => throw ArgumentError('Invalid MeditationGoal: $value'),
    );
  }
}

enum DurationOption {
  min5,
  min10,
  min15,
}

extension DurationOptionExtension on DurationOption {
  String get displayName {
    switch (this) {
      case DurationOption.min5:
        return '5 min';
      case DurationOption.min10:
        return '10 min';
      case DurationOption.min15:
        return '15 min';
    }
  }

  String get displayNameFull {
    switch (this) {
      case DurationOption.min5:
        return '5 minutes';
      case DurationOption.min10:
        return '10 minutes';
      case DurationOption.min15:
        return '15 minutes';
    }
  }

  int get seconds {
    switch (this) {
      case DurationOption.min5:
        return 30;
      case DurationOption.min10:
        return 90;
      case DurationOption.min15:
        return 120;
    }
  }

  String toJson() => name;
  static DurationOption? fromJson(String? value) {
    if (value == null) return null;
    return DurationOption.values.firstWhere(
          (e) => e.name == value,
      orElse: () => throw ArgumentError('Invalid DurationOption: $value'),
    );
  }
}

enum VoiceStyle {
  soft,
  neutral,
  deep,
}

extension VoiceStyleExtension on VoiceStyle {
  String get displayName {
    switch (this) {
      case VoiceStyle.soft:
        return 'Soft';
      case VoiceStyle.neutral:
        return 'Neutral';
      case VoiceStyle.deep:
        return 'Deep';
    }
  }

  String toJson() => name;
  static VoiceStyle? fromJson(String? value) {
    if (value == null) return null;
    return VoiceStyle.values.firstWhere(
          (e) => e.name == value,
      orElse: () => throw ArgumentError('Invalid VoiceStyle: $value'),
    );
  }
}

enum BackgroundSound {
  nature,
  ambientMusic,
  rain,
  none,
}

extension BackgroundSoundExtension on BackgroundSound {
  String get displayName {
    switch (this) {
      case BackgroundSound.nature:
        return 'Nature';
      case BackgroundSound.ambientMusic:
        return 'Ambient music';
      case BackgroundSound.rain:
        return 'Rain';
      case BackgroundSound.none:
        return 'None';
    }
  }

  String toJson() => name;
  static BackgroundSound? fromJson(String? value) {
    if (value == null) return null;
    return BackgroundSound.values.firstWhere(
          (e) => e.name == value,
      orElse: () => throw ArgumentError('Invalid BackgroundSound: $value'),
    );
  }
}

enum EditField { goal, duration, voiceStyle, backgroundSound }