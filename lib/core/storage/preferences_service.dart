import 'package:shared_preferences/shared_preferences.dart';

final class PreferencesService {
  const PreferencesService(this._preferences);

  static const _selectedLanguageKey = 'settings.selected_language';
  static const _onboardingCompletedKey = 'settings.onboarding_completed';
  static const _flagPrefix = 'flags.';

  final SharedPreferences _preferences;

  String? get selectedLanguage {
    return _preferences.getString(_selectedLanguageKey);
  }

  Future<void> setSelectedLanguage(String languageCode) {
    return _preferences.setString(_selectedLanguageKey, languageCode);
  }

  bool get isOnboardingCompleted {
    return _preferences.getBool(_onboardingCompletedKey) ?? false;
  }

  Future<void> setOnboardingCompleted({required bool value}) {
    return _preferences.setBool(_onboardingCompletedKey, value);
  }

  bool cachedFlag(String key, {bool defaultValue = false}) {
    return _preferences.getBool('$_flagPrefix$key') ?? defaultValue;
  }

  Future<void> setCachedFlag(String key, {required bool value}) {
    return _preferences.setBool('$_flagPrefix$key', value);
  }
}
