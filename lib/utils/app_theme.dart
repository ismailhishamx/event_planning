import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    // bottomSheetTheme: BottomSheetThemeData(backgroundColor: Colors.black),
    brightness: Brightness.light,
    scaffoldBackgroundColor: AppColors.primaryLight,
    primaryColor: AppColors.primary,
    useMaterial3: true,
  );

  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.primaryDark,
    primaryColor: AppColors.primaryDark,
    useMaterial3: true,
  );
}