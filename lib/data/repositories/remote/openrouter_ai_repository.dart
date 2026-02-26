import 'dart:convert';
import 'dart:io';

import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:http/http.dart' as http;
import 'package:meditation_app/core/analytics/analytics_hub.dart';
import 'package:meditation_app/domain/analytics/analytics_provider.dart';
import 'package:meditation_app/domain/repositories/ai_repository.dart';
import 'package:meditation_app/domain/repositories/ai_routine_repository.dart';
import 'package:path_provider/path_provider.dart';

class OpenRouterAiRepository implements AiRepository, AiRepositoryRoutine {
  final String apiKey;
  final AnalyticsHub analytics;

  OpenRouterAiRepository({
    required this.apiKey,
    required this.analytics,
  });


  @override
  Future<String?> generateMusic({
    required String prompt,
    required int lengthSeconds,
    String? webhookUrl,
  }) async {
    const String baseUrl = 'https://api.freepik.com/v1/ai/music-generation';

    final url = Uri.parse(baseUrl);
    final headers = {
      'Content-Type': 'application/json',
      'x-freepik-api-key': apiKey,
    };
    final body = jsonEncode({
      'prompt': prompt,
      'music_length_seconds': lengthSeconds,
      if (webhookUrl != null) 'webhook_url': webhookUrl,
    });

    try {
      final response = await http.post(url, headers: headers, body: body);

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonResponse = jsonDecode(response.body);
        final data = jsonResponse['data'];
        if (data != null && data['task_id'] != null) {
          print('Task created: ${data['task_id']}');
          analytics.logEvent(
            'User generate music',
            providers: {
              AnalyticsProvider.appmetrica,
              AnalyticsProvider.firebase,
              AnalyticsProvider.appsflyer,
            },
          );
          return data['task_id'];
        } else {
          print('Unexpected response: $jsonResponse');
          return null;
        }
      } else {
        analytics.logError(
          'OpenRouter API error',
          error: Exception('HTTP ${response.statusCode}'),
          stackTrace: StackTrace.current,
          providers: {
            AnalyticsProvider.appmetrica,
          },
        );
        throw Exception('OpenRouter API error: ${response.statusCode} - ${response.body}');
      }
    } catch (e, s) {
      analytics.logError(
        'OpenRouter request failed',
        error: e,
        stackTrace: s,
        providers: {
          AnalyticsProvider.appmetrica,
        },
      );
      rethrow;
    }
  }

  @override
  Future<String?> getMusicStatus({
    required String taskId,
    Duration interval = const Duration(seconds: 3),
    int maxAttempts = 20,
  }) async {
    final url = 'https://api.freepik.com/v1/ai/music-generation/$taskId';

    for (int attempt = 0; attempt < maxAttempts; attempt++) {
      final response = await http.get(
        Uri.parse(url),
        headers: {
          'x-freepik-api-key': apiKey,
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final status = data['data']['status'];

        print('Attempt $attempt → $status');

        if (status == 'COMPLETED') {
          return data['data']['generated'][0];
        }

        if (status == 'FAILED') {
          analytics.logError(
            'FAILED Get music status',
            error: Exception('Exeption ${response.statusCode}'),
            stackTrace: StackTrace.current,
            providers: {
              AnalyticsProvider.appmetrica,
            },
          );
          throw Exception('Music generation failed');
        }

      }

      await Future.delayed(interval);
    }

    analytics.logError(
      'OpenRouter API error',
      error: Exception('Timeout waiting for music generation'),
      stackTrace: StackTrace.current,
      providers: {
        AnalyticsProvider.appmetrica,
      },
    );
    throw Exception('Timeout waiting for music generation');

  }

  static Future<File> downloadMusic(String url) async {
    final directory = await getApplicationDocumentsDirectory();
    final file = File('${directory.path}/meditation.wav');

    if (await file.exists()) {
      print('File already exists, skipping download');
      return file;
    }

    final response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      await file.writeAsBytes(response.bodyBytes);
      print('Downloaded, size: ${response.bodyBytes.length}');
      return file;
    } else {
      throw Exception('Failed to download: ${response.statusCode}');
    }
  }


  String _processContent(String content) {
    return content.replaceAll('<think>', '').replaceAll('</think>', '');
  }

  @override
  Future<String> getRecommendations (String prompt) async {
    try {
      final response = await http.post(
        Uri.parse('https://openrouter.ai/api/v1/chat/completions'),
        headers: {
          'Authorization': 'Bearer $apiKey',
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'model': 'deepseek/deepseek-r1',
          'messages': [
            {'role': 'user', 'content': prompt}
          ],
          'temperature': 0.3,
          'max_tokens': 400,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final content = data['choices'][0]['message']['content'];
        return _processContent(content);
      } else {
        analytics.logError(
          'OpenRouter API error',
          error: Exception('Error with  ${response.statusCode}'),
          stackTrace: StackTrace.current,
          providers: {
            AnalyticsProvider.appmetrica,
          },
        );
        throw Exception('OpenRouter API error: ${response.statusCode} - ${response.body}');
      }
    } catch (e) {
      rethrow;
    }
  }


}






