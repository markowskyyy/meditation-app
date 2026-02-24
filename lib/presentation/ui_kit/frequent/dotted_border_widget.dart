import 'package:flutter/material.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:meditation_app/core/consts/design.dart';

class DottedBorderColumn extends StatelessWidget {
  final List<Widget> children;
  final MainAxisAlignment mainAxisAlignment;
  final CrossAxisAlignment crossAxisAlignment;
  final MainAxisSize mainAxisSize;
  final Color borderColor;
  final double strokeWidth;
  final List<double> dashPattern;
  final double radius;
  final EdgeInsetsGeometry padding;

  const DottedBorderColumn({
    super.key,
    required this.children,
    this.mainAxisAlignment = MainAxisAlignment.start,
    this.crossAxisAlignment = CrossAxisAlignment.center,
    this.mainAxisSize = MainAxisSize.min,
    this.borderColor = AppColors.grey,
    this.strokeWidth = 1,
    this.dashPattern = const [6, 8],
    this.radius = 32,
    this.padding = const EdgeInsets.all(8),
  });

  @override
  Widget build(BuildContext context) {
    return DottedBorder(
      color: borderColor,
      strokeWidth: strokeWidth,
      dashPattern: dashPattern,
      borderType: BorderType.RRect,
      radius: Radius.circular(radius),
      child: Padding(
        padding: padding,
        child: Column(
          mainAxisAlignment: mainAxisAlignment,
          crossAxisAlignment: crossAxisAlignment,
          mainAxisSize: mainAxisSize,
          children: children,
        ),
      ),
    );
  }
}