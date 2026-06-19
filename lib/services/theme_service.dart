import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Global controller for the app's light/dark appearance.
///
/// Holds the single source of truth ([isDark]) that the whole UI reacts to
/// through [AppColors]. The choice is persisted with shared_preferences so it
/// survives app restarts.
class ThemeController {
  ThemeController._();

  static const String _prefKey = 'dark_mode';

  /// Whether dark mode is currently active. Rebuild the app when this changes.
  static final ValueNotifier<bool> isDark = ValueNotifier<bool>(false);

  /// Loads the saved preference. Call once before `runApp()`.
  static Future<void> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      isDark.value = prefs.getBool(_prefKey) ?? false;
    } catch (_) {
      // Default to light mode if preferences can't be read.
      isDark.value = false;
    }
  }

  /// Updates the active mode and persists it.
  static Future<void> setDark(bool value) async {
    if (isDark.value == value) return;
    isDark.value = value;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_prefKey, value);
    } catch (_) {
      // Keep the in-memory value even if persistence fails.
    }
  }
}
