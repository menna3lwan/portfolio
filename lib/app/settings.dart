import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Visitor preferences: theme and language. Stored in the browser so a return
/// visit looks the same. Storage failures are ignored: the site still works,
/// it just forgets the choice.
class AppSettings extends ChangeNotifier {
  AppSettings({this._themeMode = ThemeMode.system, this._language = 'en'});

  static const _themeKey = 'theme';
  static const _languageKey = 'language';

  static Future<AppSettings> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return AppSettings(
        themeMode: switch (prefs.getString(_themeKey)) {
          'light' => ThemeMode.light,
          'dark' => ThemeMode.dark,
          _ => ThemeMode.system,
        },
        language: prefs.getString(_languageKey) == 'ar' ? 'ar' : 'en',
      );
    } on Exception {
      return AppSettings();
    }
  }

  ThemeMode _themeMode;
  String _language;

  ThemeMode get themeMode => _themeMode;
  String get language => _language;

  /// [current] is the brightness on screen, which matters while the theme still
  /// follows the system.
  void toggleTheme(Brightness current) {
    _themeMode = current == Brightness.dark ? ThemeMode.light : ThemeMode.dark;
    _save(_themeKey, _themeMode.name);
    notifyListeners();
  }

  void toggleLanguage() {
    _language = _language == 'en' ? 'ar' : 'en';
    _save(_languageKey, _language);
    notifyListeners();
  }

  Future<void> _save(String key, String value) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(key, value);
    } on Exception {
      // Private browsing can refuse storage.
    }
  }
}
