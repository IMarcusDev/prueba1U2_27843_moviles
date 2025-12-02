import 'package:flutter/material.dart';
import '../app_colors.dart';

class ModernCardTheme {
  static CardThemeData theme = CardThemeData(
    color: AppColors.surface,
    elevation: 0,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(20),
      side: const BorderSide(color: AppColors.border),
    ),
    margin: const EdgeInsets.only(bottom: 16),
  );
}
