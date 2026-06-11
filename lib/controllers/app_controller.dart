import 'package:flutter/material.dart';
import '../core/services/local_storage_service.dart';

class AppController extends ChangeNotifier {
  final LocalStorageService _storage;

  AppController(this._storage);

  ThemeMode _themeMode = ThemeMode.system;
  bool _onboardingSeen = false;

  ThemeMode get themeMode => _themeMode;
  bool get onboardingSeen => _onboardingSeen;

  Future<void> init() async {
    _themeMode = _storage.loadThemeMode();
    _onboardingSeen = _storage.loadOnboardingSeen();
    notifyListeners();
  }

  Future<void> toggleTheme() async {
    _themeMode = _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    await _storage.saveThemeMode(_themeMode);
    notifyListeners();
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    _themeMode = mode;
    await _storage.saveThemeMode(mode);
    notifyListeners();
  }

  Future<void> markOnboardingSeen() async {
    _onboardingSeen = true;
    await _storage.saveOnboardingSeen(true);
    notifyListeners();
  }
}
