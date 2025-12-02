import 'package:flutter/material.dart';
import '../app_colors.dart';

class ModernAppBarTheme {
  static const AppBarTheme theme = AppBarTheme(
    backgroundColor: AppColors.background,
    elevation: 0,
    centerTitle: false,
    scrolledUnderElevation: 0,
    iconTheme: IconThemeData(color: AppColors.textPrimary),
    titleTextStyle: TextStyle(
      color: AppColors.textPrimary,
      fontSize: 24,
      fontWeight: FontWeight.w800,
      letterSpacing: -0.5,
      fontFamily: 'Roboto',
    ),
  );
}