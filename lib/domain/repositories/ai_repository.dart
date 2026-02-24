abstract class AiRepository {
  Future<String?> generateMusic({
    required String prompt,
    required int lengthSeconds,
    String? webhookUrl,
  });
  Future<String?> getMusicStatus({
    required String taskId,
    Duration interval = const Duration(seconds: 3),
    int maxAttempts = 20,
  });
}