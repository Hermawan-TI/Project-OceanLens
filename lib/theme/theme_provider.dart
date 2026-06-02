import 'package:flutter/material.dart';

class ThemeProvider extends ValueNotifier<ThemeMode> {
  ThemeProvider() : super(ThemeMode.light);

  bool get isDark => value == ThemeMode.dark;

  void toggle(bool dark) {
    value = dark ? ThemeMode.dark : ThemeMode.light;
  }
}

// Global singleton
final themeProvider = ThemeProvider();
