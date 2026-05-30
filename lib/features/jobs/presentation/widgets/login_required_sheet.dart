import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/localization/app_localizations.dart';
import '../../../../app/router/route_names.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/widgets.dart';

Future<void> showLoginRequiredSheet(
  BuildContext context, {
  required String title,
}) {
  return showModalBottomSheet<void>(
    context: context,
    builder: (context) {
      return AppBottomSheetContainer(
        title: title,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              context.tr('Bu amal uchun akkauntingizga kirishingiz kerak.'),
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: AppSpacing.lg),
            PrimaryButton(
              label: 'Kirish',
              onPressed: () {
                Navigator.of(context).pop();
                context.go(RoutePaths.signIn);
              },
            ),
            const SizedBox(height: AppSpacing.sm),
            SecondaryButton(
              label: 'Keyinroq',
              onPressed: () => Navigator.of(context).pop(),
            ),
          ],
        ),
      );
    },
  );
}
