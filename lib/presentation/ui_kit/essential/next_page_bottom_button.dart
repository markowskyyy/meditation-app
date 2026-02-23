import 'package:flutter/material.dart';
import 'package:meditation_app/core/consts/design.dart';

class NextPageBottomButton extends StatelessWidget {
  final String text;
  final VoidCallback func;
  final bool enabled;
  const NextPageBottomButton({
    super.key,
    required this.text,
    required this.func,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: func,
      child: Container(
          height: 64,
          width: double.infinity,
          padding: EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: enabled ? Colors.black : AppColors.white,
            borderRadius: BorderRadius.circular(32),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(width: 56),
              Text(
                text,
                style: AppTextStyles.title.copyWith(color: enabled ? Colors.white : AppColors.greyText)),
              Container(
                height: 56,
                width: 56,
                decoration: BoxDecoration(
                    color: enabled ? Colors.white.withAlpha(40) : AppColors.background,
                    shape: BoxShape.circle
                ),
                child: Icon(
                    Icons.arrow_forward,
                    color: enabled ? Colors.white : AppColors.grey
                ),
              )
            ],
          )
      ),
    );
  }
}
