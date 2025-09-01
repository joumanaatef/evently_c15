import 'package:event/utils/app_colors.dart';
import 'package:event/utils/app_styles.dart';
import 'package:flutter/material.dart';

class AppTheme{
  static final ThemeData lightTheme=ThemeData(
    primaryColor: AppColors.primaryLight,
      focusColor:AppColors.whiteColor,
    appBarTheme: AppBarTheme(

    ),
    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: AppColors.primaryLight,
      type: BottomNavigationBarType.fixed,
      unselectedItemColor: AppColors.whiteColor,
      selectedItemColor:  AppColors.whiteColor,
      showUnselectedLabels: true,
      selectedLabelStyle: AppStyles.bold12White,
        unselectedLabelStyle:AppStyles.bold12White
    ),
    scaffoldBackgroundColor:AppColors.whiteBgColor,
    textTheme: TextTheme(
      headlineLarge:AppStyles.bold20Black,
      headlineMedium:AppStyles.medium16Primary,
      headlineSmall: AppStyles.medium16White

    ),
    floatingActionButtonTheme:FloatingActionButtonThemeData(
      backgroundColor: AppColors.primaryLight,
        shape:StadiumBorder(
            side: BorderSide(
                width: 4,
                color: AppColors.whiteColor
            )
        )
    )

  );
  static final ThemeData darkTheme=ThemeData(
    primaryColor:AppColors.primaryDark,
    focusColor:AppColors.primaryLight,
      appBarTheme: AppBarTheme(

      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
          backgroundColor: AppColors.primaryDark,
          type: BottomNavigationBarType.fixed,
          unselectedItemColor: AppColors.whiteColor,
          selectedItemColor:  AppColors.whiteColor,
          showUnselectedLabels: true,
          selectedLabelStyle: AppStyles.bold12White,
          unselectedLabelStyle:AppStyles.bold12White
      ),
      floatingActionButtonTheme:FloatingActionButtonThemeData(
          backgroundColor: AppColors.primaryDark,
        shape:StadiumBorder(
side: BorderSide(
  width: 4,
  color: AppColors.whiteColor
)
        )
      ),
      scaffoldBackgroundColor:AppColors.primaryDark,

  textTheme: TextTheme(
  headlineLarge:AppStyles.bold20White,
      headlineMedium:AppStyles.medium16White,
      headlineSmall: AppStyles.medium16White
  ));
}