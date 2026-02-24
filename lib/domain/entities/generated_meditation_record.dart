import 'package:meditation_app/domain/entities/meditation_settings.dart';

class GeneratedMeditationRecord {
  final String taskId;
  final String? musicUrl;
  final MeditationSettings settings;
  final DateTime createdAt;

  GeneratedMeditationRecord({
    required this.taskId,
    this.musicUrl,
    required this.settings,
    required this.createdAt,
  });

  factory GeneratedMeditationRecord.empty() {
    return GeneratedMeditationRecord(
      taskId: '',
      musicUrl: null,
      settings: MeditationSettings(),
      createdAt: DateTime.fromMillisecondsSinceEpoch(0),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'taskId': taskId,
      'musicUrl': musicUrl,
      'settings': settings.toJson(),
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory GeneratedMeditationRecord.fromJson(Map<String, dynamic> json) {
    return GeneratedMeditationRecord(
      taskId: json['taskId'] as String,
      musicUrl: json['musicUrl'] as String?,
      settings: MeditationSettings.fromJson(json['settings'] as Map<String, dynamic>),
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }
}