import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTheme {
  static ThemeData theme = ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: AppColors.blanc,
    primaryColor: AppColors.bleu,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.blanc,
      foregroundColor: AppColors.noir,
      elevation: 0,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.jaune,
        foregroundColor: AppColors.noir,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    ),
  );
}