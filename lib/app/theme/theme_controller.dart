import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Owns app-level appearance settings persisted in SharedPreferences:
/// - theme_mode: system | light | dark
/// - theme_color: ARGB int of the seed color (default #6464FF)
class ThemeController extends ChangeNotifier {
  static const String _kThemeMode = 'theme_mode';
  static const String _kThemeColor = 'theme_color';
  static const int _defaultSeed = 0xFF6464FF;

  final SharedPreferences _prefs;

  ThemeMode _themeMode;
  Color _seedColor;

  ThemeController(this._prefs)
      : _themeMode = _parseThemeMode(_prefs.getString(_kThemeMode)),
        _seedColor = Color(_prefs.getInt(_kThemeColor) ?? _defaultSeed);

  ThemeMode get themeMode => _themeMode;
  Color get seedColor => _seedColor;

  Future<void> setThemeMode(ThemeMode mode) async {
    if (mode == _themeMode) return;
    _themeMode = mode;
    notifyListeners();
    await _prefs.setString(_kThemeMode, mode.name);
  }

  Future<void> setSeedColor(Color color) async {
    if (color.toARGB32() == _seedColor.toARGB32()) return;
    _seedColor = color;
    notifyListeners();
    await _prefs.setInt(_kThemeColor, color.toARGB32());
  }

  Future<void> resetTheme() async {
    _themeMode = ThemeMode.system;
    _seedColor = const Color(_defaultSeed);
    notifyListeners();
    await _prefs.remove(_kThemeMode);
    await _prefs.remove(_kThemeColor);
  }

  static ThemeMode _parseThemeMode(String? value) {
    switch (value) {
      case 'light':
        return ThemeMode.light;
      case 'dark':
        return ThemeMode.dark;
      default:
        return ThemeMode.system;
    }
  }
}