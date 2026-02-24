import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import 'package:meditation_app/core/background.dart';
import 'package:meditation_app/core/consts/design.dart';
import 'package:meditation_app/data/repositories/remote/openrouter_ai_repository.dart';
import 'package:meditation_app/gen/assets.gen.dart';
import 'package:meditation_app/presentation/pages/home/bottom_sheets/breathing_exercise_botoom_sheet.dart';
import 'package:meditation_app/presentation/pages/home/widgets/action_button.dart';
import 'package:meditation_app/presentation/pages/home/bottom_sheets/meditation_generation_bottom_sheet.dart';
import 'package:meditation_app/presentation/pages/home/widgets/recommended_sessions_widget.dart';
import 'package:meditation_app/presentation/ui_kit/ui_kit.dart';


import 'dart:convert';
import 'package:http/http.dart' as http;
import 'dart:io' show Directory, File;

import 'package:path_provider/path_provider.dart';



class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          color: AppColors.background,
          image: Background.image
        ),
        child: SingleChildScrollView(
          physics: ClampingScrollPhysics(),
          child: SafeArea(
            child: Column(
              children: [
                Text('Hello', style: AppTextStyles.largeTitle),
                const Text(
                  'How are you \n feeling today?',
                  style: AppTextStyles.headline300,
                  textAlign: TextAlign.center,
                ),
                const Gap(36),
                RoundedContainer(
                  child: Column(
                    children: [
                      Padding(
                        padding: EdgeInsets.all(16),
                        child: Column(
                          children: [
                            ActionButton.upper(
                              label: 'GENERATE MEDITATION',
                              imagePath: Assets.icons.yoga03,
                              onTap: () => _openMeditationFlow(),
                            ),
                            const Gap(4),
                            ActionButton(
                              label: 'BREATHING EXERCISE',
                              imagePath: Assets.icons.yoga02,
                              onTap: () => _openBreathingFlow(),
                            ),
                            const Gap(4),
                            ActionButton.lower(
                              label: 'DAILY ROUTINE',
                              imagePath: Assets.icons.yogaMat,
                              onTap: () {},
                            ),
                          ],
                        ),
                      ),
                      const Gap(8),
                      Divider(height: 1, color: Colors.grey[350]),
                      const Gap(24),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  "Today's Meditation",
                                  style: AppTextStyles.subtitle
                                ),
                                const Text(
                                  'Sunday, 30 Nov',
                                  style: AppTextStyles.body
                                ),
                              ],
                            ),
                            const Gap(12),
                            TodayMeditationCard(
                              transitionFunc: () async {
                                // final taskId = '09080d0d-83ee-4a30-8f86-f7caff238d26';
                                final taskId = '451fdb3e-4e8d-4393-9025-1cbe29ea23cf';

                                // try {
                                //   final musicUrl = await waitForMusic(taskId: taskId);
                                //   print('🎵 Music ready: $musicUrl');
                                //
                                //
                                //   final file = await downloadMusic(musicUrl!);
                                //
                                //   final exists = await file.exists();
                                //   final length = await file.length();
                                //   print('File exists: $exists, size: $length bytes');
                                //
                                //   if (!exists || length == 0) {
                                //     throw Exception('Файл не загружен или пуст');
                                //   }
                                //
                                //   // Создаём плеер
                                //   final player = AudioPlayer();
                                //
                                //   // Воспроизводим локальный файл (правильный способ)
                                //   await player.setAudioSource(AudioSource.uri(Uri.parse(musicUrl!)));
                                //   await player.play();
                                // } catch (e) {
                                //   print('Error: $e');
                                // }
                                //




                                //   // 1. Создаём задачу
                                //   final taskId = await generateMusic(
                                //     prompt: 'Meditation slow music',
                                //     lengthSeconds: 60,
                                //   );
                                //
                                //   if (taskId == null) {
                                //     print('Не удалось создать задачу');
                                //     return;
                                //   }
                                //
                                //   // 2. Polling статуса
                                //   bool completed = false;
                                //   while (!completed) {
                                //     await Future.delayed(Duration(seconds: 3)); // ждём 3 секунды
                                //     final statusData = await getTaskStatus(taskId);
                                //     if (statusData == null) {
                                //       print('Ошибка получения статуса');
                                //       break;
                                //     }
                                //
                                //     final status = statusData['status'];
                                //     print('Текущий статус: $status');
                                //
                                //     if (status == 'COMPLETED') {
                                //       completed = true;
                                //       final urls = statusData['generated'] as List;
                                //       print('Музыка готова: $urls');
                                //     } else if (status == 'FAILED') {
                                //       print('Генерация не удалась');
                                //       break;
                                //     }
                                //     // else продолжаем опрос (IN_PROGRESS, CREATED...)
                                // }
                              }
                            ),
                          ],
                        ),
                      ),
                      const Gap(24),
                      Divider(height: 1, color: Colors.grey[350]),
                      const Gap(24),
                      RecommendedSessionsWidget()
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _openMeditationFlow() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      isDismissible: true,
      backgroundColor: Colors.black.withAlpha(55),
      builder: (context) => MeditationGenerationBottomSheet(),
    );
  }

  void _openBreathingFlow() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      isDismissible: true,
      backgroundColor: Colors.black.withAlpha(55),
      builder: (context) => BreathingExerciseBotoomSheet(),
    );
  }
}



class MeditationSession {
  final String title;
  final String duration;
  final String category;
  final String imagePath;

  MeditationSession({
    required this.title,
    required this.duration,
    required this.category,
    required this.imagePath,
  });
}

List<MeditationSession> recommendedSessions = [
  MeditationSession(
    title: 'Morning Calm',
    duration: '5 MIN',
    category: 'MORNING',
    imagePath: 'assets/images/home/morning_calm.png',
  ),
  MeditationSession(
    title: 'Deep Sleep',
    duration: '10 MIN',
    category: 'SLEEP',
    imagePath: 'assets/images/home/deep_sleep.png',
  ),
  MeditationSession(
    title: 'Focus Flow',
    duration: '7 MIN',
    category: 'FOCUS',
    imagePath: 'assets/images/home/focus_flow.png',
  ),
];

// /// Запускает задачу на Replicate
// Future<Map<String, dynamic>?> startPrediction(String prompt) async {
//   const replicateToken = 'r8_MhBnborTO0BZIGYCmhJ6NE33lZp5GsP2NHh3b';
//   const modelVersion = 'meta/musicgen:671ac645ce5e552cc63a54a2bbff63fcf798043055d2dac5fc9e36a837eedcfb';
//   final url = Uri.parse('https://api.replicate.com/v1/predictions');
//   final headers = {
//     'Authorization': 'Token $replicateToken',
//     'Content-Type': 'application/json',
//   };
//   final body = jsonEncode({
//     'version': modelVersion,
//     'input': {
//       'prompt': prompt,
//       'duration': 20, // длительность в секундах (макс 30)
//       'temperature': 1.0, // можно менять для разнообразия
//     },
//   });
//
//   final response = await http.post(url, headers: headers, body: body);
//   if (response.statusCode == 201) {
//     return jsonDecode(response.body);
//   } else {
//     print('Ошибка запуска: ${response.statusCode} - ${response.body}');
//     return null;
//   }
// }
//
// /// Опрашивает статус задачи до завершения (макс 30 попыток ~ 1 минута)
// Future<String?> waitForPrediction(String getUrl) async {
//   const replicateToken = 'r8_MhBnborTO0BZIGYCmhJ6NE33lZp5GsP2NHh3b';
//   final url = Uri.parse(getUrl);
//   final headers = {'Authorization': 'Token $replicateToken'};
//
//   for (int i = 0; i < 30; i++) {
//     await Future.delayed(Duration(seconds: 2));
//     final response = await http.get(url, headers: headers);
//     if (response.statusCode == 200) {
//       final data = jsonDecode(response.body);
//       if (data['status'] == 'succeeded') {
//         // Выходные данные: строка (одно аудио) или список
//         return data['output'] is List ? data['output'][0] : data['output'];
//       } else if (data['status'] == 'failed') {
//         print('Статус failed: ${data['error']}');
//         return null;
//       }
//       // Иначе status = 'starting' или 'processing' — продолжаем опрос
//     } else {
//       print('Ошибка опроса: ${response.statusCode}');
//       return null;
//     }
//   }
//   print('Таймаут ожидания');
//   return null;
// }
//
// /// Скачивает аудио по URL и воспроизводит
// Future<void> downloadAndPlay(String audioUrl) async {
//   final response = await http.get(Uri.parse(audioUrl));
//   if (response.statusCode == 200) {
//     final tempDir = Directory.systemTemp;
//     final file = File('${tempDir.path}/generated_music.wav');
//     await file.writeAsBytes(response.bodyBytes);
//     print('💾 Аудио сохранено во временный файл: ${file.path}');
//
//     final player = AudioPlayer();
//     await player.play(DeviceFileSource(file.path));
//     print('🔊 Воспроизведение... (остановите приложение, чтобы прервать)');
//     // Держим приложение активным, чтобы музыка играла (в реальном приложении управляйте плеером)
//     await Future.delayed(Duration(seconds: 30));
//   } else {
//     print('Ошибка скачивания аудио: ${response.statusCode}');
//   }
// }
//
// const hfToken = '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';
// const modelId = 'suno/bark-small';
//
// Future<List<int>> generateAudio(String prompt) async {
//   final url = Uri.parse('https://api-inference.huggingface.co/models/$modelId');
//   final headers = {
//     'Authorization': 'Bearer $hfToken',
//     'Content-Type': 'application/json',
//   };
//   final body = jsonEncode({'inputs': prompt});
//
//   final response = await http.post(url, headers: headers, body: body);
//   if (response.statusCode == 200) {
//     return response.bodyBytes;
//   } else if (response.statusCode == 503) {
//     print('Модель загружается, ждём...');
//     await Future.delayed(Duration(seconds: 20));
//     return generateAudio(prompt);
//   } else {
//     print('Ошибка ${response.statusCode}: ${response.body}');
//     return [];
//   }
// }
//
// Future<void> fetchMusicData() async {
//   const apiKey = 'db4bce2c-f348-479b-ad52-4ad5eddef652';
//   const url = 'https://api.musicapi.ai/v1/search'; // пример endpoint
//
//   final uri = Uri.parse(url).replace(queryParameters: {
//     'query': 'lofi',
//     'limit': '5',
//   });
//
//   final response = await http.get(
//     uri,
//     headers: {
//       'Authorization': 'Bearer $apiKey',
//       'Content-Type': 'application/json',
//     },
//   );
//
//   if (response.statusCode == 200) {
//     final data = jsonDecode(response.body);
//     print('Ответ API:');
//     print(data);
//   } else {
//     print('Ошибка ${response.statusCode}: ${response.body}');
//   }
// }

// Future<void> generateMusic() async {
//   const apiKey = '1158c0ba-4e36-47e4-b6c8-a3f91cb6099a';
//   const url = 'https://api.musicapi.ai/v1/generate';
//
//   final response = await http.post(
//     Uri.parse(url),
//     headers: {
//       'Authorization': 'Bearer $apiKey',
//       'Content-Type': 'application/json',
//     },
//     body: jsonEncode({
//       'prompt': 'chill ambient background music',
//       'duration': 30,
//       'format': 'mp3',
//     }),
//   );
//
//   if (response.statusCode == 200) {
//     final data = jsonDecode(response.body);
//     print('Музыка сгенерирована:');
//     print(data);
//   } else {
//     print('Ошибка ${response.statusCode}: ${response.body}');
//   }
// }






Future<void> getMusicGenerationStatus(String taskId) async {
  const apiKey = 'YOUR_FREEPIK_API_KEY';
  final url =
      'https://api.freepik.com/v1/ai/music-generation/$taskId';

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

    print('Status: $status');

    if (status == 'COMPLETED') {
      final List generated = data['data']['generated'];
      print('Music URL: ${generated.first}');
    }
  } else {
    print('Error ${response.statusCode}: ${response.body}');
  }
}
Future<String?> generateMusic({
  required String prompt,
  required int lengthSeconds,
  String? webhookUrl,
}) async {
  const String apiKey = 'FPSXf3bc89474bca5d56917d58919a26647d';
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
        return data['task_id'];
      } else {
        print('Unexpected response: $jsonResponse');
        return null;
      }
    } else {
      print('Error ${response.statusCode}: ${response.body}');
      return null;
    }
  } catch (e) {
    print('Exception: $e');
    return null;
  }
}


Future<String?> waitForMusic({
  required String taskId,
  Duration interval = const Duration(seconds: 3),
  int maxAttempts = 20,
}) async {
  const String apiKey = 'FPSXf3bc89474bca5d56917d58919a26647d';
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
        throw Exception('Music generation failed');
      }
    }

    await Future.delayed(interval);
  }

  throw Exception('Timeout waiting for music generation');
}

// Future<File> downloadMusic(String url) async {
//   final response = await http.get(Uri.parse(url));
//
//   final dir = await getApplicationDocumentsDirectory();
//   final file = File('${dir.path}/meditation_music.wav');
//
//   await file.writeAsBytes(response.bodyBytes);
//
//   print('✅ Saved to ${file.path}');
//   return file;
// }


// Future<File> downloadMusic(String url) async {
//   final response = await http.get(Uri.parse(url));
//
//   final dir = await getApplicationDocumentsDirectory();
//   final file = File('${dir.path}/meditation.wav');
//
//   await file.writeAsBytes(response.bodyBytes);
//   return file;
// }

// Future<File> downloadMusic(String url) async {
//   final directory = await getApplicationDocumentsDirectory();
//   final file = File('${directory.path}/meditation.wav'); // фиксированное имя
//
//   // Если файл уже существует, возможно, его не нужно скачивать заново
//   if (await file.exists()) {
//     print('File already exists, skipping download');
//     return file;
//   }
//
//   // Скачиваем
//   final response = await http.get(Uri.parse(url));
//   if (response.statusCode == 200) {
//     await file.writeAsBytes(response.bodyBytes);
//     print('Downloaded, size: ${response.bodyBytes.length}');
//     return file;
//   } else {
//     throw Exception('Failed to download: ${response.statusCode}');
//   }
// }