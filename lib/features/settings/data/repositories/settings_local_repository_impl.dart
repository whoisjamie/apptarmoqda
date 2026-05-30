import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/storage/preferences_service.dart';
import '../../domain/entities/app_language.dart';
import '../../domain/entities/local_app_settings.dart';
import '../../domain/repositories/settings_local_repository.dart';

final preferencesServiceProvider = FutureProvider<PreferencesService>((
  ref,
) async {
  final preferences = await SharedPreferences.getInstance();
  return PreferencesService(preferences);
});

final settingsLocalRepositoryProvider = FutureProvider<SettingsLocalRepository>(
  (ref) async {
    final preferencesService = await ref.watch(
      preferencesServiceProvider.future,
    );
    return SettingsLocalRepositoryImpl(preferencesService);
  },
);

final class SettingsLocalRepositoryImpl implements SettingsLocalRepository {
  const SettingsLocalRepositoryImpl(this._preferences);

  static const _newMessagesFlag = 'notifications.new_messages';
  static const _applicationUpdatesFlag = 'notifications.application_updates';
  static const _interviewRemindersFlag = 'notifications.interview_reminders';
  static const _safetyNoticesFlag = 'notifications.safety_notices';

  final PreferencesService _preferences;

  @override
  Future<LocalAppSettings> getSettings() async {
    return LocalAppSettings(
      language: AppLanguage.fromKey(_preferences.selectedLanguage),
      onboardingCompleted: _preferences.isOnboardingCompleted,
      newMessagesEnabled: _preferences.cachedFlag(
        _newMessagesFlag,
        defaultValue: true,
      ),
      applicationUpdatesEnabled: _preferences.cachedFlag(
        _applicationUpdatesFlag,
        defaultValue: true,
      ),
      interviewRemindersEnabled: _preferences.cachedFlag(
        _interviewRemindersFlag,
        defaultValue: true,
      ),
      safetyNoticesEnabled: _preferences.cachedFlag(
        _safetyNoticesFlag,
        defaultValue: true,
      ),
    );
  }

  @override
  Future<void> updateLanguage(AppLanguage language) {
    return _preferences.setSelectedLanguage(language.key);
  }

  @override
  Future<void> updateOnboardingCompleted({required bool value}) {
    return _preferences.setOnboardingCompleted(value: value);
  }

  @override
  Future<void> updateNotificationPreference({
    required NotificationPreference preference,
    required bool value,
  }) {
    return _preferences.setCachedFlag(_flagFor(preference), value: value);
  }

  String _flagFor(NotificationPreference preference) {
    return switch (preference) {
      NotificationPreference.newMessages => _newMessagesFlag,
      NotificationPreference.applicationUpdates => _applicationUpdatesFlag,
      NotificationPreference.interviewReminders => _interviewRemindersFlag,
      NotificationPreference.safetyNotices => _safetyNoticesFlag,
    };
  }
}
