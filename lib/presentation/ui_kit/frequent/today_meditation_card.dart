import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:meditation_app/core/consts/design.dart';
import 'package:meditation_app/domain/entities/generated_meditation_record.dart';
import 'package:meditation_app/domain/entities/meditation_settings.dart';
import 'package:meditation_app/gen/assets.gen.dart';
import 'package:meditation_app/presentation/ui_kit/ui_kit.dart';

class TodayMeditationCard extends StatelessWidget {
  final VoidCallback transitionFunc;
  final GeneratedMeditationRecord data;
  final Function(String id) deleteFunc;
  final bool canDelete;

  const TodayMeditationCard({
    super.key,
    required this.transitionFunc,
    required this.deleteFunc,
    this.canDelete = false,
    required this.data,
  });

  factory TodayMeditationCard.history({
    required Function(String id) deleteFunc,
    required GeneratedMeditationRecord data,
  }) {
    return TodayMeditationCard(
      transitionFunc: () {},
      deleteFunc: deleteFunc,
      canDelete: true,
      data: data,
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: transitionFunc,
      child: Container(
        height: 96,
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(28),
        ),
        child: Row(
          children: [
            Container(
              width: 92,
              height: 92,
              decoration: BoxDecoration(
                color: Colors.grey.withOpacity(0.2),
                borderRadius: BorderRadius.circular(24),
                image: DecorationImage(
                    image: AssetImage(Assets.images.nature.frame7.path)
                )
              ),
            ),
            const Gap(12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    data.settings.duration?.displayNameFull ?? '2 Min',
                    style: AppTextStyles.subtitle
                  ),
                  const Gap(4),
                  Text(
                    data.settings.buildMeditationDescription,
                    style: AppTextStyles.body.copyWith(color: AppColors.grey),
                    overflow: TextOverflow.ellipsis,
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
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(
                          child: SvgPicture.asset(Assets.icons.yogaMat),
                          height: 16,
                          width: 16,
                        ),
                        const Gap(4),
                        Text(
                          'DAILY ROUTINE',
                          style: AppTextStyles.bodySmallBold.copyWith(color: AppColors.green)
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            if (canDelete) GestureDetector(
              onTap: () => deleteFunc(data.taskId),
              child: Container(
                height: 32,
                width: 32,
                alignment: Alignment.center,
                margin: EdgeInsets.only(left: 12, right: 4),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.background,
                ),
                child: SvgPicture.asset(Assets.icons.trash)
              ),
            )
          ],
        ),
      ),
    );
  }
}