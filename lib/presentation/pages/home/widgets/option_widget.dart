import 'package:flutter/material.dart';
import 'package:meditation_app/presentation/pages/home/home_page.dart';



class OptionWidget extends StatelessWidget {
  final String text;
  final bool isSelected;
  final VoidCallback onTap;
  final bool isCenter;

  const OptionWidget({
    super.key,
    required this.text,
    required this.isSelected,
    required this.onTap,
    this.isCenter = false,
  });

  factory OptionWidget.history({
    required String text,
    required bool isSelected,
    required VoidCallback onTap,
}) {
    return OptionWidget(
      text: text,
      isSelected: isSelected,
      onTap: onTap,
      isCenter: true,
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 36,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        alignment: isCenter ? Alignment.center : Alignment.centerLeft,
        decoration: BoxDecoration(
          color: isSelected
              ? Colors.black
              : Colors.black.withOpacity(0.05),
          borderRadius: BorderRadius.circular(30),
        ),
        child: Text(
          text,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.grey,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
            fontSize: 14,
          ),
        ),
      ),
    );
  }
}