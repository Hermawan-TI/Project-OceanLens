import 'package:flutter/material.dart';
import '../services/theme_service.dart';

/// App color palette.
///
/// Colors are exposed as getters so they adapt to the active mode
/// (see [ThemeController]). Light-mode values are unchanged from before; dark
/// mode swaps surfaces/ink while keeping the same layout and brand accents.
/// Because these are getters (not `const`), they must not be used inside
/// `const` expressions.
class AppColors {
  static bool get _dark => ThemeController.isDark.value;

  // Semantic accents — identical in both modes.
  static Color get positive => const Color(0xFF4CAF50);
  static Color get negative => const Color(0xFFF44336);
  static Color get teal => const Color(0xFF00897B);

  // Brand yellow — softened in dark mode (less saturated, lower glare) so it
  // doesn't clash against dark surfaces while staying the same gold accent.
  static Color get primary =>
      _dark ? const Color(0xFFCBAE57) : const Color(0xFFE8C840);
  static Color get neutral =>
      _dark ? const Color(0xFFCBAE57) : const Color(0xFFE8C840);

  // Surfaces & ink — swapped for dark mode.
  static Color get background =>
      _dark ? const Color(0xFF121212) : const Color(0xFFF0F0F0);
  static Color get white => _dark ? const Color(0xFF1E1E1E) : Colors.white;
  static Color get cardBg =>
      _dark ? const Color(0xFF1E1E1E) : const Color(0xFFFFFFFF);
  static Color get black => _dark ? const Color(0xFFF5F5F5) : Colors.black;
  static Color get darkGrey =>
      _dark ? const Color(0xFFBDBDBD) : const Color(0xFF333333);
  static Color get grey =>
      _dark ? const Color(0xFF9E9E9E) : const Color(0xFF888888);
  static Color get lightGrey =>
      _dark ? const Color(0xFF2C2C2C) : const Color(0xFFE0E0E0);
  static Color get lightBlue =>
      _dark ? const Color(0xFF15323F) : const Color(0xFFE3F2FD);
  static Color get checkered =>
      _dark ? const Color(0xFF3A3A3A) : const Color(0xFFCCCCCC);
}

class AppTheme {
  /// Theme for the currently active mode. The app rebuilds this whenever
  /// [ThemeController.isDark] changes.
  static ThemeData get theme => _build(
    ThemeController.isDark.value ? Brightness.dark : Brightness.light,
  );

  static ThemeData _build(Brightness brightness) {
    return ThemeData(
      brightness: brightness,
      fontFamily: 'Roboto',
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primary,
        brightness: brightness,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.white,
        elevation: 0,
        iconTheme: IconThemeData(color: AppColors.black),
        titleTextStyle: TextStyle(
          color: AppColors.black,
          fontWeight: FontWeight.bold,
          fontSize: 16,
        ),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: AppColors.white,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.grey,
        type: BottomNavigationBarType.fixed,
        elevation: 8,
      ),
    );
  }
}
