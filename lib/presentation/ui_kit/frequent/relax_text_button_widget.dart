import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:meditation_app/core/consts/design.dart';
import 'package:meditation_app/gen/assets.gen.dart';
import 'package:meditation_app/presentation/ui_kit/ui_kit.dart';

class RelaxTextButtonWidget extends StatelessWidget {
  const RelaxTextButtonWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(28)
      ),
      child: Row(
        children: [
          Container(
            height: 88,
            width: 88,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: Color.fromRGBO(119, 201, 126, 0.16),
            ),
            margin: EdgeInsets.all(4),
            padding: EdgeInsets.all(20),
            child: SvgPicture.asset(Assets.icons.yogaMat),
          ),
          const Gap(12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'RELAX',
                style: AppTextStyles.subtitle,
              ),
              const Gap(8),
              Text(
                'Calm your mind and body',
                style: AppTextStyles.body.copyWith(color: Colors.grey),
              ),
              RichText(
                textAlign: TextAlign.center,
                text: TextSpan(
                  style: const TextStyle(fontSize: 18, color: Colors.white70),
                  children: [
                    TextSpan(
                      text: 'Inhale ',
                      style: AppTextStyles.body.copyWith(color: Colors.grey),
                    ),
                    TextSpan(
                      text: '4 sec. ',
                      style: AppTextStyles.body.copyWith(fontWeight: FontWeight.bold),
                    ),
                    TextSpan(
                      text: 'Exhale ',
                      style: AppTextStyles.body.copyWith(color: Colors.grey),
                    ),
                    TextSpan(
                      text: '6 sec.',
                      style: AppTextStyles.body.copyWith(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
