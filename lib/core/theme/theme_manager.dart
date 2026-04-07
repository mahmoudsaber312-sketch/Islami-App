import 'package:flutter/material.dart';
import 'package:islami_app/core/theme/app_colors.dart';

abstract class ThemeManager {

  static ThemeData lightTheme ()=> ThemeData(
  scaffoldBackgroundColor: AppColors.scaffoldBackgroundColor,

    bottomNavigationBarTheme: BottomNavigationBarThemeData(
      backgroundColor: AppColors.primaryColor,
      showSelectedLabels: true,
      showUnselectedLabels: false,
      selectedItemColor: Colors.white,
      selectedLabelStyle: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w700,
        color: Colors.white,
      ),
    )
  );
}