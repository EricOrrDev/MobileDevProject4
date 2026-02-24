import 'package:project4/db/preferences_manager.dart';

class FakeJournalPreferences implements JournalPreferences {
  bool isDarkMode = false;

  @override
  Future<bool> getDarkMode() async {
    return isDarkMode;
  }

  @override
  Future<void> setDarkMode(bool value) async {
    isDarkMode = value;
  }
}
