import 'package:evently_sun_c15/utils/app_colors.dart';
import 'package:evently_sun_c15/utils/app_styles.dart';
import 'package:flutter/material.dart';

class AppTheme {
  static final ThemeData lightTheme = ThemeData(
      primaryColor: AppColors.primaryLight,
      scaffoldBackgroundColor: AppColors.whiteBgColor,
    textTheme: TextTheme(headlineLarge: AppStyles.bold20Black),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
          backgroundColor: AppColors.transparentColor,
          type: BottomNavigationBarType.fixed,
          elevation: 0,
          selectedItemColor: AppColors.whiteColor,
          unselectedItemColor: AppColors.whiteColor,
          showUnselectedLabels: true,
          selectedLabelStyle: AppStyles.bold12White,
          unselectedLabelStyle: AppStyles.bold12White),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: AppColors.primaryLight,
          shape: StadiumBorder(
              side: BorderSide(width: 4, color: AppColors.whiteColor))
          // RoundedRectangleBorder(
          //   borderRadius: BorderRadius.circular(30),
          //   side: BorderSide(
          //     color: AppColors.whiteColor,
          //     width: 4
          //   )
          // )
          ));

  static final ThemeData darkTheme = ThemeData(
      primaryColor: AppColors.primaryDark,
      scaffoldBackgroundColor: AppColors.primaryDark,
      textTheme: TextTheme(headlineLarge: AppStyles.bold20White),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
          backgroundColor: AppColors.transparentColor,
          type: BottomNavigationBarType.fixed,
          elevation: 0,
          selectedItemColor: AppColors.whiteColor,
          unselectedItemColor: AppColors.whiteColor,
          showUnselectedLabels: true,
          selectedLabelStyle: AppStyles.bold12White,
          unselectedLabelStyle: AppStyles.bold12White),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: AppColors.primaryDark,
          shape: StadiumBorder(
              side: BorderSide(width: 4, color: AppColors.whiteColor))
          // RoundedRectangleBorder(
          //   borderRadius: BorderRadius.circular(30),
          //   side: BorderSide(
          //     color: AppColors.whiteColor,
          //     width: 4
          //   )
          // )
          ));
}
