import 'package:flutter/material.dart';

class AppColors {
  static const Color primary = Color(0xFFE8C840);
  static const Color background = Color(0xFFF0F0F0);
  static const Color white = Colors.white;
  static const Color black = Colors.black;
  static const Color darkGrey = Color(0xFF333333);
  static const Color grey = Color(0xFF888888);
  static const Color lightGrey = Color(0xFFE0E0E0);
  static const Color positive = Color(0xFF4CAF50);
  static const Color neutral = Color(0xFFE8C840);
  static const Color negative = Color(0xFFF44336);
  static const Color teal = Color(0xFF00897B);
  static const Color lightBlue = Color(0xFFE3F2FD);
  static const Color cardBg = Color(0xFFFFFFFF);
  static const Color checkered = Color(0xFFCCCCCC);
}

class AppTheme {
  static ThemeData get theme => ThemeData(
        fontFamily: 'Roboto',
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.white,
          elevation: 0,
          iconTheme: IconThemeData(color: AppColors.black),
          titleTextStyle: TextStyle(
            color: AppColors.black,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: AppColors.white,
          selectedItemColor: AppColors.primary,
          unselectedItemColor: AppColors.grey,
          type: BottomNavigationBarType.fixed,
          elevation: 8,
        ),
      );
}
