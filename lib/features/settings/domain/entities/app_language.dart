import 'package:flutter/widgets.dart';

enum AppLanguage {
  uzbekLatin('uz', 'O‘zbekcha'),
  uzbekCyrillic('uz_cyrl', 'Ўзбекча'),
  russian('ru', 'Русский'),
  english('en', 'English');

  const AppLanguage(this.key, this.label);

  final String key;
  final String label;

  Locale get locale {
    return switch (this) {
      AppLanguage.uzbekLatin => const Locale.fromSubtags(
        languageCode: 'uz',
        scriptCode: 'Latn',
      ),
      AppLanguage.uzbekCyrillic => const Locale.fromSubtags(
        languageCode: 'uz',
        scriptCode: 'Cyrl',
      ),
      AppLanguage.russian => const Locale('ru'),
      AppLanguage.english => const Locale('en'),
    };
  }

  static AppLanguage fromKey(String? key) {
    return AppLanguage.values.firstWhere(
      (language) => language.key == key,
      orElse: () => AppLanguage.uzbekLatin,
    );
  }
}
