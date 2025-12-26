import 'package:shared_preferences/shared_preferences.dart';

/// Manages the current app language used for API requests.
///
/// The selected language is persisted in [SharedPreferences] so it survives
/// app restarts. It is consumed by the `LanguageInterceptor` to attach
/// the `Accept-Language` header to every request.
class LanguageService {
  static const _languageKey = 'api_language';

  final SharedPreferences _prefs;

  LanguageService(this._prefs);

  /// Returns the current language code (e.g. `en` or `ar`).
  ///
  /// Defaults to `en` if nothing has been stored.
  String getCurrentLanguage() {
    return _prefs.getString(_languageKey) ?? 'en';
  }

  /// Persists the selected language code.
  ///
  /// You can call this whenever the user switches the app language.
  Future<void> setCurrentLanguage(String languageCode) async {
    await _prefs.setString(_languageKey, languageCode);
  }
}


