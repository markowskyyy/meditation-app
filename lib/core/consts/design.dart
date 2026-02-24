import 'package:flutter/material.dart';

class AppColors {
  static const Color background = Color.fromRGBO(246, 247, 250, 1);
  static const Color green = Color.fromRGBO(119, 201, 126, 1);
  static const Color orange = Color(0xFFFFA726);
  static const Color blue = Color.fromRGBO(112, 203, 255, 1);
  static const Color white = Colors.white;
  static const Color darkText = Color(0xFF333333);
  static const Color greyText = Color.fromRGBO(123, 126, 137, 1);
  static const Color lightGrey = Color.fromRGBO(253, 253, 254, 1);
  static const Color grey = Color.fromRGBO(207, 207, 207, 1);
  static const Color red = Color(0xFFEF5350);
  static const Color black = Colors.black;
}

class AppTextStyles {
  static const String fontFamily = 'Nunito';

  // Заголовки
  static const TextStyle headline = TextStyle(
    fontFamily: fontFamily,
    fontSize: 40,
    fontWeight: FontWeight.w800,
    color: AppColors.darkText,
  );

  static const TextStyle headline300 = TextStyle(
    fontFamily: fontFamily,
    fontSize: 40,
    fontWeight: FontWeight.w300,
    color: AppColors.darkText,
  );

  static const TextStyle largeTitle = TextStyle(
    fontFamily: fontFamily,
    fontSize: 28,
    fontWeight: FontWeight.bold,
    color: AppColors.darkText,
  );

  static const TextStyle title = TextStyle(
    fontFamily: fontFamily,
    fontSize: 20,
    fontWeight: FontWeight.bold,
    color: AppColors.darkText,
  );

  static const TextStyle subtitle = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.darkText,
  );

  // Основной текст
  static const TextStyle body = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.normal,
    color: AppColors.darkText,
  );

  static const TextStyle bodySmall = TextStyle(
    fontFamily: fontFamily,
    fontSize: 12,
    fontWeight: FontWeight.normal,
    color: AppColors.grey,
  );

  static const TextStyle bodySmallBold = TextStyle(
    fontFamily: fontFamily,
    fontSize: 12,
    fontWeight: FontWeight.bold,
    color: AppColors.grey,
  );

  // Кнопки
  static const TextStyle button = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: Colors.white,
  );

  static const TextStyle buttonLight = TextStyle(
    fontFamily: fontFamily,
    fontSize: 16,
    fontWeight: FontWeight.w600,
    color: AppColors.darkText,
  );

  // Цифры/статистика
  static const TextStyle statNumber = TextStyle(
    fontFamily: fontFamily,
    fontSize: 36,
    fontWeight: FontWeight.bold,
    color: AppColors.darkText,
  );

  static const TextStyle statLabel = TextStyle(
    fontFamily: fontFamily,
    fontSize: 14,
    fontWeight: FontWeight.normal,
    color: AppColors.grey,
  );
}