import 'dart:convert';

import 'package:meditation_app/core/usecase/usecase.dart';
import 'package:meditation_app/domain/entities/daily_routine.dart';
import 'package:meditation_app/domain/entities/meditation_settings.dart';
import 'package:meditation_app/domain/repositories/ai_routine_repository.dart';

class GenerateRoutine implements UseCase<DailyRoutine?, MeditationSettings> {
  final AiRepositoryRoutine repository;

  GenerateRoutine({required this.repository});

  @override
  Future<DailyRoutine?> call({required MeditationSettings params}) async {
    final prompt = buildPrompt(params);
    final response = await repository.getRecommendations(prompt);

    try {
      return _parseResponse(response);
    } catch (e) {
      return null;
    }
  }
}

String buildPrompt(MeditationSettings settings) {
  return '''
Ты — персональный ассистент по медитации и осознанности. 
Составь для пользователя ежедневную рутину на основе его настроек и истории.

Настройки пользователя:
- Предпочтительное время медитации: ${settings.duration}
- Цель: ${settings.goal}


Верни результат строго в формате JSON без дополнительного текста. Структура:
{
  "morning": {
    "type": "meditation/breathing/relax",
    "title": "Утренняя медитация",
    "description": "Короткая практика для бодрости"
  },
  "afternoon": {
    "type": "...",
    "title": "...",
    "description": "..."
  },
  "evening": {
    "type": "...",
    "title": "...",
    "description": "..."
  }
}
''';
}


DailyRoutine? _parseResponse(String response) {
  try {
    String cleaned = response.trim();
    if (cleaned.startsWith('```json')) {
      cleaned = cleaned.substring(7);
    } else if (cleaned.startsWith('```')) {
      cleaned = cleaned.substring(3);
    }
    if (cleaned.endsWith('```')) {
      cleaned = cleaned.substring(0, cleaned.length - 3);
    }
    cleaned = cleaned.trim();

    final Map<String, dynamic> json = jsonDecode(cleaned);
    return DailyRoutine.fromJson(json);
  } catch (e) {
    print('Ошибка парсинга JSON: $e\nОтвет: $response');
    return null;
  }
}