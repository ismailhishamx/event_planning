import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    // textTheme: GoogleFonts.interTextTheme(),


    primaryColor: AppColors.primaryLight,
    bottomNavigationBarTheme: BottomNavigationBarThemeData(elevation: 0, showUnselectedLabels: true),

    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: AppColors.primaryLight,
      shape: StadiumBorder(
        side: BorderSide(color: AppColors.whiteColor, width: 4),

        // backgroundColor: Colors.transparent,
      ),
    ),
  );

  static ThemeData darkTheme = ThemeData(
    // textTheme: GoogleFonts.interTextTheme(),

    primaryColor: AppColors.primaryDark,
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      elevation: 0,

      showUnselectedLabels: true,

      // backgroundColor: Colors.transparent
    ),

    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: AppColors.primaryDark,
      shape: StadiumBorder(side: BorderSide(color: AppColors.whiteColor, width: 4)),
    ),
  );
}
