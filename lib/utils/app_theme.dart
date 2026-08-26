import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    // appBarTheme: AppBarTheme(
    //   backgroundColor: AppColors.primaryLight,
    // ),
    // bottomSheetTheme: BottomSheetThemeData(backgroundColor: Colors.black),
    scaffoldBackgroundColor: AppColors.primaryLight,

  );

  static ThemeData darkTheme = ThemeData(
    appBarTheme: AppBarTheme(
      backgroundColor: AppColors.primaryDark,
    ),
    scaffoldBackgroundColor: AppColors.primaryDark,

  );
}