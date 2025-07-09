import 'package:evently_sun_c15/utils/app_colors.dart';
import 'package:evently_sun_c15/utils/app_styles.dart';
import 'package:flutter/material.dart';

class AppTheme {
  static final ThemeData lightTheme = ThemeData(
      primaryColor: AppColors.primaryLight,
      focusColor: AppColors.whiteColor,
      dividerColor: AppColors.greyColor,
      scaffoldBackgroundColor: AppColors.whiteBgColor,
      appBarTheme: const AppBarTheme(
        iconTheme: IconThemeData(color: AppColors.primaryLight),
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        )),
      ),
      textTheme: TextTheme(
          headlineLarge: AppStyles.bold20Black,
          headlineMedium: AppStyles.medium16Primary,
          headlineSmall: AppStyles.medium16White,
          titleLarge: AppStyles.medium16Black,
          titleMedium: AppStyles.medium16Grey),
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
      focusColor: AppColors.primaryLight,
      dividerColor: AppColors.whiteColor,
      scaffoldBackgroundColor: AppColors.primaryDark,
      appBarTheme: const AppBarTheme(
        iconTheme: IconThemeData(color: AppColors.primaryLight),
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        )),
      ),
      textTheme: TextTheme(
          headlineLarge: AppStyles.bold20White,
          headlineMedium: AppStyles.medium16White,
          headlineSmall: AppStyles.medium16White,
          titleLarge: AppStyles.medium16White,
          titleMedium: AppStyles.medium16White),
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
