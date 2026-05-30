import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tarmoqda_candidate/app/router/route_names.dart';
import 'package:tarmoqda_candidate/core/storage/preferences_service.dart';
import 'package:tarmoqda_candidate/features/settings/data/repositories/settings_local_repository_impl.dart';
import 'package:tarmoqda_candidate/features/settings/domain/entities/app_language.dart';
import 'package:tarmoqda_candidate/features/settings/domain/repositories/settings_local_repository.dart';

void main() {
  group('AppLanguage', () {
    test('parses stored keys and falls back to Uzbek Latin', () {
      expect(AppLanguage.fromKey('ru'), AppLanguage.russian);
      expect(AppLanguage.fromKey('uz_cyrl'), AppLanguage.uzbekCyrillic);
      expect(AppLanguage.fromKey('missing'), AppLanguage.uzbekLatin);
      expect(AppLanguage.fromKey(null), AppLanguage.uzbekLatin);
      expect(AppLanguage.uzbekLatin.locale.scriptCode, 'Latn');
      expect(AppLanguage.uzbekCyrillic.locale.scriptCode, 'Cyrl');
      expect(AppLanguage.english.locale.languageCode, 'en');
      expect(AppLanguage.russian.locale.languageCode, 'ru');
    });
  });

  group('SettingsLocalRepositoryImpl', () {
    test(
      'persists language, onboarding, and notification preferences',
      () async {
        SharedPreferences.setMockInitialValues(<String, Object>{});
        final preferences = await SharedPreferences.getInstance();
        final repository = SettingsLocalRepositoryImpl(
          PreferencesService(preferences),
        );

        await repository.updateLanguage(AppLanguage.english);
        await repository.updateOnboardingCompleted(value: true);
        await repository.updateNotificationPreference(
          preference: NotificationPreference.newMessages,
          value: false,
        );

        final settings = await repository.getSettings();
        expect(settings.language, AppLanguage.english);
        expect(settings.onboardingCompleted, isTrue);
        expect(settings.newMessagesEnabled, isFalse);
        expect(settings.applicationUpdatesEnabled, isTrue);
      },
    );
  });

  group('Settings routes', () {
    test('uses stable nested paths', () {
      expect(RoutePaths.settings, '/settings');
      expect(RoutePaths.settingsLanguage, '/settings/language');
      expect(RoutePaths.settingsAccount, '/settings/account');
      expect(RoutePaths.settingsHelp, '/settings/help');
    });
  });
}
