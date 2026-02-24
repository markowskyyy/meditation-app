import 'package:meditation_app/domain/entities/generated_meditation_record.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class MeditationHistoryStorage {
  static const String _key = 'meditation_history';

  Future<void> saveRecord(GeneratedMeditationRecord record) async {
    final prefs = await SharedPreferences.getInstance();
    final List<String>? existingJsonList = prefs.getStringList(_key);
    final List<GeneratedMeditationRecord> records = existingJsonList != null
        ? existingJsonList.map((jsonStr) => GeneratedMeditationRecord.fromJson(jsonDecode(jsonStr))).toList()
        : [];

    // Добавляем новую запись (можно в начало или конец)
    records.insert(0, record); // новые сверху

    final newJsonList = records.map((r) => jsonEncode(r.toJson())).toList();
    await prefs.setStringList(_key, newJsonList);
  }

  Future<List<GeneratedMeditationRecord>> getHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final List<String>? jsonList = prefs.getStringList(_key);
    if (jsonList == null) return [];
    return jsonList.map((jsonStr) => GeneratedMeditationRecord.fromJson(jsonDecode(jsonStr))).toList();
  }

  Future<void> clearHistory() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key);
  }

  // Опционально: удалить конкретную запись по taskId
  Future<void> deleteRecord(String taskId) async {
    final prefs = await SharedPreferences.getInstance();
    final List<String>? jsonList = prefs.getStringList(_key);
    if (jsonList == null) return;
    final records = jsonList.map((jsonStr) => GeneratedMeditationRecord.fromJson(jsonDecode(jsonStr))).toList();
    records.removeWhere((r) => r.taskId == taskId);
    final newJsonList = records.map((r) => jsonEncode(r.toJson())).toList();
    await prefs.setStringList(_key, newJsonList);
  }
}

