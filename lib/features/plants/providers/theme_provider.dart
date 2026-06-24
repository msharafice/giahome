import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final themeProvider =
    StateNotifierProvider<ThemeNotifier, ThemeMode>((ref) {
  return ThemeNotifier();
});

class ThemeNotifier extends StateNotifier<ThemeMode> {
  ThemeNotifier() : super(ThemeMode.light);

  // تغییر تم با سوییچ
  void toggleTheme(bool isDark) {
    state = isDark ? ThemeMode.dark : ThemeMode.light;
  }

  // فعال کردن دارک مود
  void setDarkMode() {
    state = ThemeMode.dark;
  }

  // فعال کردن لایت مود
  void setLightMode() {
    state = ThemeMode.light;
  }

  // جابه‌جایی بین دو حالت
  void switchTheme() {
    state = state == ThemeMode.light
        ? ThemeMode.dark
        : ThemeMode.light;
  }
}