import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppSharedPref {
  static const localeKey = 'app_locale';
  static const themeKey = 'app_theme';

  static Future<void> setAppLocale(String locale) async {
    final sharedRef = await SharedPreferences.getInstance();

    sharedRef.setString(localeKey, locale);
  }

  static Future<String> getAppLocale() async {
    final sharedRef = await SharedPreferences.getInstance();

    return sharedRef.getString(localeKey) ?? 'en';
  }

  static Future<ThemeMode> getAppTheme() async {
    final sharedRef = await SharedPreferences.getInstance();

    return sharedRef.getString(themeKey) == 'light'
        ? ThemeMode.light
        : ThemeMode.dark;
  }

  static Future<void> setAppTheme(String theme) async {
    final sharedRef = await SharedPreferences.getInstance();

    sharedRef.setString(themeKey, theme);
  }
}
