import 'package:flutter/material.dart';
import 'package:meditation_app/core/consts/design.dart';
import 'package:meditation_app/presentation/ui_kit/ui_kit.dart';

class TodayMeditationCard extends StatelessWidget {
  final VoidCallback onTap;

  const TodayMeditationCard({Key? key, required this.onTap}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 96,
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Row(
          children: [
            Container(
              width: 92,
              height: 92,
              decoration: BoxDecoration(
                color: Colors.grey.withOpacity(0.2),
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Icon(
                Icons.image,
                color: Colors.white,
                size: 32,
              ),
            ),
            const Gap(12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    '2 MINUTES',
                    style: AppTextStyles.subtitle
                  ),
                  const Gap(4),
                  Text(
                    'Take a quick meditation break',
                    style: AppTextStyles.body.copyWith(color: AppColors.grey)
                  ),
                  const Gap(4),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.green.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      'DAILY ROUTINE',
                      style: AppTextStyles.bodySmallBold.copyWith(color: AppColors.green)
                    ),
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