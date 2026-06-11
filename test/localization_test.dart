import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tarmoqda_candidate/app/localization/app_localizations.dart';

void main() {
  group('AppLocalizations', () {
    test('keeps Uzbek Latin as the source locale', () {
      const localizations = AppLocalizations(
        Locale.fromSubtags(languageCode: 'uz', scriptCode: 'Latn'),
      );

      expect(localizations.text('Ish qidirish'), 'Ish qidirish');
    });

    test('transliterates Uzbek Latin fallback copy into Cyrillic', () {
      const localizations = AppLocalizations(
        Locale.fromSubtags(languageCode: 'uz', scriptCode: 'Cyrl'),
      );

      expect(localizations.text('Ish qidirish'), 'Иш қидириш');
      expect(localizations.text('Yangi imkoniyat'), 'Янги имконият');
    });

    test('uses explicit English and Russian translations', () {
      const english = AppLocalizations(Locale('en'));
      const russian = AppLocalizations(Locale('ru'));

      expect(english.text('Kirish'), 'Sign in');
      expect(russian.text('Kirish'), 'Войти');
    });

    test('translates personalized greeting and keeps the name as-is', () {
      const english = AppLocalizations(Locale('en'));
      const russian = AppLocalizations(Locale('ru'));
      const cyrillic = AppLocalizations(
        Locale.fromSubtags(languageCode: 'uz', scriptCode: 'Cyrl'),
      );

      expect(english.text('Salom, Jamshid'), 'Hello, Jamshid');
      expect(russian.text('Salom, Jamshid'), 'Здравствуйте, Jamshid');
      expect(cyrillic.text('Salom, Jamshid'), 'Салом, Jamshid');
    });

    test('translates dynamic count labels', () {
      const english = AppLocalizations(Locale('en'));
      const russian = AppLocalizations(Locale('ru'));

      expect(english.text('12 ta vakansiya'), '12 jobs');
      expect(russian.text('4 ta bildirishnoma'), '4 уведомлений');
    });

    test(
      'keeps server content unchanged when translating known labels only',
      () {
        const cyrillic = AppLocalizations(
          Locale.fromSubtags(languageCode: 'uz', scriptCode: 'Cyrl'),
        );

        expect(cyrillic.textKnown('Ish qidirish'), 'Иш қидириш');
        expect(cyrillic.textKnown('Uzum Market'), 'Uzum Market');
        expect(
          cyrillic.textKnown('Senior Flutter Developer'),
          'Senior Flutter Developer',
        );
      },
    );
  });
}
