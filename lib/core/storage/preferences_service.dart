import 'package:shared_preferences/shared_preferences.dart';

import '../utils/logger.dart';

final class PreferencesService {
  const PreferencesService(this._preferences);

  static const _selectedLanguageKey = 'settings.selected_language';
  static const _onboardingCompletedKey = 'settings.onboarding_completed';
  static const _flagPrefix = 'flags.';

  final SharedPreferences _preferences;

  String? get selectedLanguage {
    final language = _preferences.getString(_selectedLanguageKey);
    AppLogger.debug(
      'Preferences read selected language',
      fields: {'hasLanguage': language != null, 'language': language},
    );
    return language;
  }

  Future<void> setSelectedLanguage(String languageCode) {
    AppLogger.debug(
      'Preferences set selected language',
      fields: {'language': languageCode},
    );
    return _preferences.setString(_selectedLanguageKey, languageCode);
  }

  bool get isOnboardingCompleted {
    final value = _preferences.getBool(_onboardingCompletedKey) ?? false;
    AppLogger.debug(
      'Preferences read onboarding completed',
      fields: {'value': value},
    );
    return value;
  }

  Future<void> setOnboardingCompleted({required bool value}) {
    AppLogger.debug(
      'Preferences set onboarding completed',
      fields: {'value': value},
    );
    return _preferences.setBool(_onboardingCompletedKey, value);
  }

  bool cachedFlag(String key, {bool defaultValue = false}) {
    final value = _preferences.getBool('$_flagPrefix$key') ?? defaultValue;
    AppLogger.debug(
      'Preferences read cached flag',
      fields: {'key': key, 'value': value},
    );
    return value;
  }

  Future<void> setCachedFlag(String key, {required bool value}) {
    AppLogger.debug(
      'Preferences set cached flag',
      fields: {'key': key, 'value': value},
    );
    return _preferences.setBool('$_flagPrefix$key', value);
  }
}
