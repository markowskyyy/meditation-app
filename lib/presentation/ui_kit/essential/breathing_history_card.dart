import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:meditation_app/core/consts/design.dart';
import 'package:meditation_app/domain/entities/breathing_settings.dart';
import 'package:meditation_app/gen/assets.gen.dart';
import 'package:meditation_app/presentation/ui_kit/ui_kit.dart';

class BreathingHistoryCard extends StatelessWidget {
  final BreathingSettings session;
  final VoidCallback? onTap;

  const BreathingHistoryCard({super.key, required this.session, this.onTap});

  @override
  Widget build(BuildContext context) {
    // Выбираем иконку в зависимости от настроения

    final moodText = session.mood?.displayName ?? 'Unknown';
    final durationText = session.duration?.displayName ?? '? min';
    final subtitle = '$moodText • $durationText';

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(
          children: [
            SvgPicture.asset(Assets.icons.yoga02),
            const Gap(16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Дыхательная практика',
                    style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w600),
                  ),
                  Text(
                    subtitle,
                    style: AppTextStyles.body.copyWith(color: AppColors.grey),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}