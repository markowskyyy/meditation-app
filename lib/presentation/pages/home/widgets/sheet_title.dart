import 'package:flutter/material.dart';
import 'package:meditation_app/core/consts/design.dart';
import 'package:meditation_app/presentation/ui_kit/ui_kit.dart';

class SheetTitle extends StatelessWidget {
  final String title;
  final VoidCallback? onClose;
  final bool canGoBack;

  const SheetTitle({
    super.key,
    required this.title,
    this.onClose,
    this.canGoBack = false,
  });

  factory SheetTitle.edit({
    required String title,
    required VoidCallback backFunc,
  }) {
    return SheetTitle(
      title: title,
      onClose: backFunc,
      canGoBack: true,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Gap(8),
        Container(
          height: 5,
          width: 36,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(5),
            color: AppColors.grey,
          ),
        ),
        const Gap(8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CrossWidget(
              onTap: onClose ?? () => Navigator.of(context).pop(),
              isArrowButton: canGoBack,
            ),
            Text(
              title,
              style: AppTextStyles.subtitle,
            ),
            const Gap(36), // для симметрии
          ],
        ),
      ],
    );
  }
}