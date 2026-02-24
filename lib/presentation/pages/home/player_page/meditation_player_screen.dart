import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:meditation_app/core/consts/design.dart';
import 'package:meditation_app/domain/entities/generated_meditation_record.dart';
import 'package:meditation_app/domain/entities/meditation_settings.dart';
import 'package:meditation_app/gen/assets.gen.dart';
import 'package:meditation_app/presentation/pages/home/widgets/sheet_title.dart';
import 'package:meditation_app/presentation/providers/audio_player_provider.dart';
import 'package:meditation_app/presentation/providers/providers.dart';
import 'package:meditation_app/presentation/ui_kit/ui_kit.dart';

class MeditationPlayerScreen extends ConsumerStatefulWidget {
  final GeneratedMeditationRecord record;
  const MeditationPlayerScreen({super.key, required this.record});

  @override
  ConsumerState<MeditationPlayerScreen> createState() => _MeditationPlayerScreenState();
}

class _MeditationPlayerScreenState extends ConsumerState<MeditationPlayerScreen> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        ref.read(showBottomNavProvider.notifier).state = false;
      }
    });

    _play();
  }

  @override
  void dispose() {
    ref.read(showBottomNavProvider.notifier).state = true;
    ref.read(audioPlayerControllerProvider.notifier).stop();
    super.dispose();
  }

  Future<void> _play() async {
    try {
      await ref.read(audioPlayerControllerProvider.notifier).play(widget.record);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Ошибка: $e')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = ref.read(audioPlayerControllerProvider.notifier);
    final isPlayingAsync = ref.watch(isPlayingProvider);
    final positionAsync = ref.watch(positionProvider);
    final durationAsync = ref.watch(durationProvider);

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(Assets.images.nature.playerBg.path),
            fit: BoxFit.fill
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GlassCrossWidget(
                  icon: const Icon(
                    Icons.close, color: Colors.white,
                  ),
                  onTap: () => context.go('/'),
                ),
                Spacer(),
                _buildControls(context, controller, isPlayingAsync),
                Spacer(),
                _buildProgress(context, positionAsync, durationAsync),
                Spacer()
                // Кнопки управления
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProgress(BuildContext context,
      AsyncValue<Duration> positionAsync,
      AsyncValue<Duration?> durationAsync) {
    return Column(
      children: [
        LinearProgressIndicator(
          value: (durationAsync.value != null && durationAsync.value! > Duration.zero)
              ? (positionAsync.value?.inMilliseconds ?? 0) / durationAsync.value!.inMilliseconds
              : 0,
          backgroundColor: Colors.grey[300],
          valueColor: const AlwaysStoppedAnimation<Color>(Colors.blue),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              _formatDuration(positionAsync.value ?? Duration.zero),
              style: AppTextStyles.body.copyWith(color: AppColors.grey),
            ),
            Text(
              _formatDuration(durationAsync.value ?? Duration.zero),
              style: AppTextStyles.body.copyWith(color: AppColors.grey),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildControls(BuildContext context,
      AudioPlayerController controller,
      AsyncValue<bool> isPlayingAsync) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        GlassCrossWidget(
          size: 44,
          icon: Icon(
            Icons.restart_alt,
            size: 20,
            color: Colors.white,
          ),
          onTap: () async {
            if (isPlayingAsync.value == true) {
              await controller.pause();
            } else {
              await controller.resume();
            }
          },
        ),
        const Gap(16),
        GlassCrossWidget(
          size: 92,
          icon: Icon(
            isPlayingAsync.value == true ? Icons.pause : Icons.play_arrow,
            size: 48,
            color: Colors.white,
          ),
          onTap: () async {
            if (isPlayingAsync.value == true) {
              await controller.pause();
            } else {
              await controller.resume();
            }
          },
        ),
        const Gap(16),
        GlassCrossWidget(
          size: 44,
          icon: Icon(
            Icons.refresh,
            size: 20,
            color: Colors.white,
          ),
          onTap: () async {
            if (isPlayingAsync.value == true) {
              await controller.pause();
            } else {
              await controller.resume();
            }
          },
        ),
        // IconButton(
        //   iconSize: 56,
        //   icon: Icon(
        //     isPlayingAsync.value == true ? Icons.pause_circle : Icons.play_circle,
        //   ),
        //   onPressed: () async {
        //     if (isPlayingAsync.value == true) {
        //       await controller.pause();
        //     } else {
        //       await controller.resume();
        //     }
        //   },
        // ),
        // const SizedBox(width: 16),
        // IconButton(
        //   iconSize: 40,
        //   icon: const Icon(Icons.stop),
        //   onPressed: controller.stop,
        // ),
      ],
    );
  }

  String _formatTitle(MeditationSettings settings) {
    final parts = <String>[];
    if (settings.goal != null) parts.add(settings.goal!.displayName);
    if (settings.backgroundSound != null && settings.backgroundSound != BackgroundSound.none) {
      parts.add('с ${settings.backgroundSound!.displayName}');
    }
    return parts.isNotEmpty ? parts.join(' • ') : 'Медитация';
  }

  String _formatDuration(Duration d) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    final minutes = twoDigits(d.inMinutes.remainder(60));
    final seconds = twoDigits(d.inSeconds.remainder(60));
    return '$minutes:$seconds';
  }
}