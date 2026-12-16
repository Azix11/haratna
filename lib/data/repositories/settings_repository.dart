import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// يحفظ لغة التطبيق على الجهاز، ويبلّغ الواجهة عند تغيّرها.
class SettingsRepository extends ChangeNotifier {
  SettingsRepository(this._prefs)
    : _locale = Locale(_prefs.getString(_localeKey) ?? 'ar');

  static const _localeKey = 'locale';

  final SharedPreferences _prefs;

  Locale _locale;
  Locale get locale => _locale;

  Future<void> setLocale(Locale locale) async {
    if (locale == _locale) return;
    _locale = locale;
    notifyListeners();
    await _prefs.setString(_localeKey, locale.languageCode);
  }
}
