import 'package:flutter/material.dart';

import '../../../../app/localization/app_localizations.dart';
import '../../../../app/theme/app_spacing.dart';

class NotificationFilterBar extends StatelessWidget {
  const NotificationFilterBar({
    required this.unreadOnly,
    required this.onChanged,
    super.key,
  });

  final bool unreadOnly;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSpacing.sm,
      children: [
        ChoiceChip(
          label: Text(context.tr('Barchasi')),
          selected: !unreadOnly,
          onSelected: (_) => onChanged(false),
        ),
        ChoiceChip(
          label: Text(context.tr('O‘qilmagan')),
          selected: unreadOnly,
          onSelected: (_) => onChanged(true),
        ),
      ],
    );
  }
}
