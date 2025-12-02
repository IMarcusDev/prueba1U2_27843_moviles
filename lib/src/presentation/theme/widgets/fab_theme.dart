import 'package:flutter/material.dart';
import '../app_colors.dart';

class ModernFabTheme {
  static const FloatingActionButtonThemeData theme = FloatingActionButtonThemeData(
    backgroundColor: AppColors.primary,
    foregroundColor: Colors.white,
    elevation: 4,
    iconSize: 24,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(16))),
  );
}