import 'package:flutter/material.dart';

import '../../../../app/localization/app_localizations.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/widgets.dart';

Future<bool> showWithdrawApplicationSheet(BuildContext context) async {
  final result = await showModalBottomSheet<bool>(
    context: context,
    builder: (context) {
      return AppBottomSheetContainer(
        title: 'Arizani qaytarib olish',
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              context.tr(
                'Bu ariza faol jarayondan olib tashlanadi. Davom etasizmi?',
              ),
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: AppSpacing.lg),
            DangerButton(
              label: 'Qaytarib olish',
              icon: Icons.undo_rounded,
              onPressed: () => Navigator.of(context).pop(true),
            ),
            const SizedBox(height: AppSpacing.sm),
            SecondaryButton(
              label: 'Bekor qilish',
              onPressed: () => Navigator.of(context).pop(false),
            ),
          ],
        ),
      );
    },
  );
  return result == true;
}
