import 'package:flutter/material.dart';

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
          label: const Text('Barchasi'),
          selected: !unreadOnly,
          onSelected: (_) => onChanged(false),
        ),
        ChoiceChip(
          label: const Text('O‘qilmagan'),
          selected: unreadOnly,
          onSelected: (_) => onChanged(true),
        ),
      ],
    );
  }
}
