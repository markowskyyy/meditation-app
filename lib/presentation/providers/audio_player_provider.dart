import 'package:just_audio/just_audio.dart';
import 'package:meditation_app/data/repositories/remote/openrouter_ai_repository.dart';
import 'package:meditation_app/presentation/providers/providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:meditation_app/domain/entities/generated_meditation_record.dart';

part 'audio_player_provider.g.dart';
@Riverpod(keepAlive: true)
class AudioPlayerController extends _$AudioPlayerController {
  AudioPlayer? _player;

  @override
  FutureOr<void> build() {
    ref.onDispose(() {
      _player?.dispose();
      _player = null;
    });
  }

  /// Воспроизвести запись.
  Future<void> play(GeneratedMeditationRecord record) async {
    final url = record.musicUrl;
    if (url == null) throw Exception('No music URL');

    _player ??= AudioPlayer();

    // СКАЧИВАЕМ
    final file = await OpenRouterAiRepository.downloadMusic(url);

    print('Playing local file: ${file.path}');

    await _player!.setFilePath(file.path);
    await _player!.play();
  }
  // Future<void> play(GeneratedMeditationRecord record) async {
  //   final url = record.musicUrl;
  //   if (url == null) throw Exception('No music URL');
  //
  //   _player ??= AudioPlayer();
  //   await _player!.setAudioSource(AudioSource.uri(Uri.parse(url)));
  //   await _player!.play();
  //
  // }

  /// Поставить на паузу.
  Future<void> pause() async {
    await _player?.pause();
  }

  /// Возобновить воспроизведение.
  Future<void> resume() async {
    await _player?.play();
  }

  /// Остановить и сбросить.
  Future<void> stop() async {
    await _player?.stop();
  }

  /// Перемотать на указанную позицию.
  Future<void> seek(Duration position) async {
    await _player?.seek(position);
  }

  /// Освободить ресурсы (вызывать при выходе из плеера, если нужно).
  Future<void> disposePlayer() async {
    await _player?.dispose();
    _player = null;
  }

  // --- Потоки для UI ---
  Stream<PlayerState> get playerStateStream => _player?.playerStateStream ?? const Stream.empty();
  Stream<Duration> get positionStream => _player?.positionStream ?? const Stream.empty();
  Stream<Duration?> get durationStream => _player?.durationStream ?? const Stream.empty();
  Stream<bool> get playingStream => _player?.playingStream ?? const Stream.empty();
}


final isPlayingProvider = StreamProvider<bool>((ref) {
  final controller = ref.watch(audioPlayerControllerProvider.notifier);
  return controller.playingStream;
});

final positionProvider = StreamProvider<Duration>((ref) {
  final controller = ref.watch(audioPlayerControllerProvider.notifier);
  return controller.positionStream;
});

final durationProvider = StreamProvider<Duration?>((ref) {
  final controller = ref.watch(audioPlayerControllerProvider.notifier);
  return controller.durationStream;
});