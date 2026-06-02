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

// Dark mode color palette
class AppColorsDark {
  static const Color background = Color(0xFF121212);
  static const Color surface = Color(0xFF1E1E1E);
  static const Color surfaceVariant = Color(0xFF2C2C2C);
  static const Color text = Color(0xFFEEEEEE);
  static const Color textSecondary = Color(0xFF888888);
  static const Color border = Color(0xFF333333);
}

// Extension untuk akses warna berdasarkan tema saat ini
extension ThemeColors on BuildContext {
  bool get isDark => Theme.of(this).brightness == Brightness.dark;
  Color get bgColor => isDark ? AppColorsDark.background : AppColors.background;
  Color get cardColor => isDark ? AppColorsDark.surface : AppColors.white;
  Color get cardVariant => isDark ? AppColorsDark.surfaceVariant : AppColors.background;
  Color get textColor => isDark ? AppColorsDark.text : AppColors.black;
  Color get borderColor => isDark ? AppColorsDark.border : AppColors.lightGrey;
  Color get appBarColor => isDark ? AppColorsDark.surface : AppColors.white;
  Color get iconColor => isDark ? AppColorsDark.text : AppColors.black;
}

class AppTheme {
  static ThemeData get theme => ThemeData(
        fontFamily: 'Roboto',
        brightness: Brightness.light,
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

  static ThemeData get darkTheme => ThemeData(
        fontFamily: 'Roboto',
        brightness: Brightness.dark,
        scaffoldBackgroundColor: AppColorsDark.background,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          brightness: Brightness.dark,
          surface: AppColorsDark.surface,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColorsDark.surface,
          elevation: 0,
          iconTheme: IconThemeData(color: AppColorsDark.text),
          titleTextStyle: TextStyle(
            color: AppColorsDark.text,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          backgroundColor: AppColorsDark.surface,
          selectedItemColor: AppColors.primary,
          unselectedItemColor: AppColorsDark.textSecondary,
          type: BottomNavigationBarType.fixed,
          elevation: 8,
        ),
        cardColor: AppColorsDark.surface,
        dividerColor: AppColorsDark.border,
      );
}
