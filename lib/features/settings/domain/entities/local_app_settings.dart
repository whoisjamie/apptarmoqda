import 'app_language.dart';

final class LocalAppSettings {
  const LocalAppSettings({
    this.language = AppLanguage.uzbekLatin,
    this.onboardingCompleted = false,
    this.newMessagesEnabled = true,
    this.applicationUpdatesEnabled = true,
    this.interviewRemindersEnabled = true,
    this.safetyNoticesEnabled = true,
  });

  final AppLanguage language;
  final bool onboardingCompleted;
  final bool newMessagesEnabled;
  final bool applicationUpdatesEnabled;
  final bool interviewRemindersEnabled;
  final bool safetyNoticesEnabled;

  LocalAppSettings copyWith({
    AppLanguage? language,
    bool? onboardingCompleted,
    bool? newMessagesEnabled,
    bool? applicationUpdatesEnabled,
    bool? interviewRemindersEnabled,
    bool? safetyNoticesEnabled,
  }) {
    return LocalAppSettings(
      language: language ?? this.language,
      onboardingCompleted: onboardingCompleted ?? this.onboardingCompleted,
      newMessagesEnabled: newMessagesEnabled ?? this.newMessagesEnabled,
      applicationUpdatesEnabled:
          applicationUpdatesEnabled ?? this.applicationUpdatesEnabled,
      interviewRemindersEnabled:
          interviewRemindersEnabled ?? this.interviewRemindersEnabled,
      safetyNoticesEnabled: safetyNoticesEnabled ?? this.safetyNoticesEnabled,
    );
  }
}
