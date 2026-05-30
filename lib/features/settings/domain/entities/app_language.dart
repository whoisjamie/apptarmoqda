enum AppLanguage {
  uzbekLatin('uz', 'O‘zbekcha'),
  uzbekCyrillic('uz_cyrl', 'Ўзбекча'),
  russian('ru', 'Русский'),
  english('en', 'English');

  const AppLanguage(this.key, this.label);

  final String key;
  final String label;

  static AppLanguage fromKey(String? key) {
    return AppLanguage.values.firstWhere(
      (language) => language.key == key,
      orElse: () => AppLanguage.uzbekLatin,
    );
  }
}
