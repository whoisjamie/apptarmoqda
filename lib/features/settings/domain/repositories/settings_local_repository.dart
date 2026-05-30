import '../entities/app_language.dart';
import '../entities/local_app_settings.dart';

abstract interface class SettingsLocalRepository {
  Future<LocalAppSettings> getSettings();

  Future<void> updateLanguage(AppLanguage language);

  Future<void> updateOnboardingCompleted({required bool value});

  Future<void> updateNotificationPreference({
    required NotificationPreference preference,
    required bool value,
  });
}

enum NotificationPreference {
  newMessages,
  applicationUpdates,
  interviewReminders,
  safetyNotices,
}
