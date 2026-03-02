import 'package:shared_preferences/shared_preferences.dart';

class AppStorage {
  static const String languageKey = 'selected_language';
  static const String demoKey = 'demo_watched';

  static Future<void> setLanguage(String language) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(languageKey, language);
  }

  static Future<String?> getLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(languageKey);
  }

  static Future<void> clearLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(languageKey);
  }

  static Future<void> setDemoWatched(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(demoKey, value);
  }

  static Future<bool> isDemoWatched() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(demoKey) ?? false;
  }
}
