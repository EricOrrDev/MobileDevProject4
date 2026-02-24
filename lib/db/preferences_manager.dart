import 'package:shared_preferences/shared_preferences.dart';

abstract class JournalPreferences {
  Future<void> setDarkMode(bool value);
  Future<bool> getDarkMode();
}

class PreferencesManager implements JournalPreferences {
  static const String themeKey = 'isDarkMode';
  static PreferencesManager? _instance;
  static SharedPreferences? _preferences;

  PreferencesManager._internal();

  factory PreferencesManager() {
    _instance ??= PreferencesManager._internal();
    return _instance!;
  }

  Future<SharedPreferences> get preferences async {
    if (_preferences != null) return _preferences!;
    _preferences = await SharedPreferences.getInstance();
    return _preferences!;
  }

  @override
  Future<void> setDarkMode(bool value) async {
    final prefs = await preferences;
    await prefs.setBool(themeKey, value);
  }

  @override
  Future<bool> getDarkMode() async {
    final prefs = await preferences;
    return prefs.getBool(themeKey) ?? false;
  }
}
