import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeProvider extends ChangeNotifier {
  bool _isDark = false;
  SharedPreferences? _prefs;

  bool get isDark => _isDark;

  Future<void> loadThemeFromPrefs() async {
    _prefs = await SharedPreferences.getInstance();
    _isDark = _prefs?.getBool('is_dark') ?? false;
    notifyListeners();
  }

  Future<void> toggleTheme() async {
    _isDark = !_isDark;
    await _prefs?.setBool('is_dark', _isDark);
    notifyListeners();
  }
}
