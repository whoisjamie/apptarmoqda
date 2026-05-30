import 'package:flutter/material.dart';

import '../../app/localization/app_localizations.dart';

class AppSearchField extends StatelessWidget {
  const AppSearchField({
    this.controller,
    this.hintText = 'Lavozim, kompaniya yoki kalit so‘z',
    this.onChanged,
    this.onSubmitted,
    this.onFilterTap,
    super.key,
  });

  final TextEditingController? controller;
  final String hintText;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final VoidCallback? onFilterTap;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      textInputAction: TextInputAction.search,
      decoration: InputDecoration(
        hintText: context.tr(hintText),
        prefixIcon: const Icon(Icons.search_rounded),
        suffixIcon: onFilterTap == null
            ? null
            : IconButton(
                tooltip: context.tr('Filtrlar'),
                onPressed: onFilterTap,
                icon: const Icon(Icons.tune_rounded),
              ),
      ),
    );
  }
}
