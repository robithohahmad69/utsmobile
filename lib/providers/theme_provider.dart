import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Theme Provider for managing app theme with iOS Minimalist design
///
/// This provider handles:
/// - Light/Dark mode switching
/// - Theme persistence
/// - iOS Minimalist theme application
class ThemeProvider extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.system;
  bool _isDarkMode = false;

  ThemeMode get themeMode => _themeMode;
  bool get isDarkMode => _isDarkMode;

  ThemeProvider() {
    _loadThemeMode();
  }

  // Load theme mode from shared preferences
  Future<void> _loadThemeMode() async {
    final prefs = await SharedPreferences.getInstance();
    final savedTheme = prefs.getString('themeMode') ?? 'system';

    switch (savedTheme) {
      case 'light':
        _themeMode = ThemeMode.light;
        _isDarkMode = false;
        break;
      case 'dark':
        _themeMode = ThemeMode.dark;
        _isDarkMode = true;
        break;
      default:
        _themeMode = ThemeMode.system;
        // For system mode, we'll determine on the fly
        _isDarkMode = false;
    }

    notifyListeners();
  }

  // Set theme mode
  Future<void> setThemeMode(ThemeMode mode) async {
    _themeMode = mode;

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('themeMode', mode.toString().split('.').last);

    // Update isDarkMode based on the theme mode
    if (mode == ThemeMode.dark) {
      _isDarkMode = true;
    } else if (mode == ThemeMode.light) {
      _isDarkMode = false;
    } else {
      // System mode - check actual brightness
      final brightness = await _getSystemBrightness();
      _isDarkMode = brightness == Brightness.dark;
    }

    notifyListeners();
  }

  // Toggle between light and dark mode
  Future<void> toggleTheme() async {
    if (_isDarkMode) {
      await setThemeMode(ThemeMode.light);
    } else {
      await setThemeMode(ThemeMode.dark);
    }
  }

  // Set light mode
  Future<void> setLightMode() async {
    await setThemeMode(ThemeMode.light);
  }

  // Set dark mode
  Future<void> setDarkMode() async {
    await setThemeMode(ThemeMode.dark);
  }

  // Set system mode
  Future<void> setSystemMode() async {
    await setThemeMode(ThemeMode.system);
  }

  // Get system brightness
  Future<Brightness> _getSystemBrightness() async {
    // This would normally use platform channels to get system brightness
    // For now, we'll default to the platform brightness
    return Brightness.light;
  }

  /// Get the current brightness
  Brightness getCurrentBrightness() {
    return _isDarkMode ? Brightness.dark : Brightness.light;
  }

  /// Check if current theme is dark
  bool get isDark => _isDarkMode;

  /// Check if current theme is light
  bool get isLight => !_isDarkMode;
}
