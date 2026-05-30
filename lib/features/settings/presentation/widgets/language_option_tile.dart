import 'package:flutter/material.dart';

import '../../domain/entities/app_language.dart';

class LanguageOptionTile extends StatelessWidget {
  const LanguageOptionTile({
    required this.language,
    required this.selected,
    required this.onTap,
    super.key,
  });

  final AppLanguage language;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: Text(language.label),
      selected: selected,
      trailing: selected
          ? const Icon(Icons.check_circle_rounded)
          : const Icon(Icons.circle_outlined),
      onTap: onTap,
    );
  }
}
