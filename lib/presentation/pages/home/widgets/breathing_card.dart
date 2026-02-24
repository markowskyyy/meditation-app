import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:meditation_app/core/consts/design.dart';
import 'package:meditation_app/domain/entities/breathing_settings.dart';
import 'package:meditation_app/gen/assets.gen.dart';
import 'package:meditation_app/presentation/ui_kit/ui_kit.dart';

class BreathingCard extends StatelessWidget {
  final VoidCallback onTap;
  final BreathingSettings data;
  const BreathingCard({super.key, required this.data, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 256,
        width: 148,
        decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(Assets.images.nature.frame8.path),
              fit: BoxFit.fitHeight
            ),
            borderRadius: BorderRadius.circular(16),
            color: Colors.indigoAccent
        ),
        padding: EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 24,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    height: 18,
                    width: 18,
                    child: SvgPicture.asset(Assets.icons.yoga02),
                  ),
                  Text(
                      'BREATHING',
                      style: AppTextStyles.body.copyWith(color: Colors.white)
                  )
                ],
              ),
            ),
            Spacer(),
            Padding(
              padding: EdgeInsets.only(left: 8, bottom: 8),
              child: Column(
                children: [
                  Text(
                    data.duration?.displayName ?? '',
                    style: AppTextStyles.body.copyWith(color: Colors.white)
                  ),
                  const Gap(4),
                  Text(
                      data.mood?.name ?? '',
                    style: AppTextStyles.body.copyWith(color: Colors.white)
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
