import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:meditation_app/gen/assets.gen.dart';
import 'package:meditation_app/presentation/ui_kit/ui_kit.dart';

class MeditationButton extends StatelessWidget {
  final VoidCallback onTap;
  final Widget icon;
  final String label;
  final String? value;
  final Color textColor;
  final double height;
  final double borderRadius;
  final double iconSize; // размер иконки внутри круга

  const MeditationButton._({
    required this.onTap,
    required this.icon,
    required this.label,
    this.value,
    this.textColor = Colors.grey,
    this.height = 56,
    this.borderRadius = 28,
    this.iconSize = 24.0,
  });

  // Meditation Goal
  factory MeditationButton.goal({
    required VoidCallback onTap,
    String? value,
  }) {
    return MeditationButton._(
      onTap: onTap,
      icon: SvgPicture.asset(Assets.icons.meditation.target01),
      label: 'Meditation Goal',
      value: value,
    );
  }

  // Duration
  factory MeditationButton.duration({
    required VoidCallback onTap,
    String? value,
  }) {
    return MeditationButton._(
      onTap: onTap,
      icon: SvgPicture.asset(Assets.icons.meditation.durationIcon),
      label: 'Duration',
      value: value,
    );
  }

  // Voice Style
  factory MeditationButton.voiceStyle({
    required VoidCallback onTap,
    String? value,
  }) {
    return MeditationButton._(
      onTap: onTap,
      icon: SvgPicture.asset(Assets.icons.meditation.voiceCricle),
      label: 'Voice Style',
      value: value,
    );
  }

  // Background Sound
  factory MeditationButton.backgroundSound({
    required VoidCallback onTap,
    String? value,
  }) {
    return MeditationButton._(
      onTap: onTap,
      icon: SvgPicture.asset(Assets.icons.meditation.backgroundSoundIcon),
      label: 'Background Sound',
      value: value,
    );
  }

  // Mood Check-in
  factory MeditationButton.moodCheckIn({
    required VoidCallback onTap,
    String? value,
  }) {
    return MeditationButton._(
      onTap: onTap,
      icon: SvgPicture.asset(Assets.icons.meditation.target01),
      label: 'Mood Check-in',
      value: value,
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: height,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(borderRadius),
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(3),
              spreadRadius: 5,
              blurRadius: 5,
            ),
          ],
        ),
        child: Row(
          children: [
            const Gap(16),
            // Контейнер для иконки с круглым фоном
            Container(
              width: 40, // фиксированный размер круга
              height: 40,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: value != null ? Colors.black : Colors.white,
              ),
              child: Center(
                child: _buildIconWithColor(),
              ),
            ),
            const Gap(24),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: TextStyle(color: textColor),
                  ),
                  if (value != null)
                    Text(
                      value!,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios, color: textColor, size: 20),
            const Gap(16),
          ],
        ),
      ),
    );
  }

  // Вспомогательный метод для применения цвета к иконке
  Widget _buildIconWithColor() {
    final sizedIcon = SizedBox(
      width: iconSize,
      height: iconSize,
      child: icon,
    );

    if (value != null) {
      // Если значение выбрано, делаем иконку белой через ColorFiltered
      return ColorFiltered(
        colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
        child: sizedIcon,
      );
    } else {
      // Иначе оставляем исходный цвет иконки
      return sizedIcon;
    }
  }
}