import 'package:flutter/material.dart';

import '../../app/localization/app_localizations.dart';
import '../../app/theme/app_radius.dart';
import '../../app/theme/app_semantic_colors.dart';
import '../../app/theme/app_spacing.dart';

class ProfileCompletionBar extends StatelessWidget {
  const ProfileCompletionBar({
    required this.value,
    this.label = 'Profil to‘ldirilishi',
    super.key,
  });

  final double value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final clampedValue = value.clamp(0, 1).toDouble();
    final percent = (clampedValue * 100).round();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                context.tr(label),
                style: Theme.of(context).textTheme.titleSmall,
              ),
            ),
            Text(
              '$percent%',
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                color: context.semanticColors.success,
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.sm),
        ClipRRect(
          borderRadius: AppRadius.circular(AppRadius.pill),
          child: LinearProgressIndicator(
            value: clampedValue,
            minHeight: 10,
            backgroundColor: Theme.of(
              context,
            ).colorScheme.surfaceContainerHighest,
            color: context.semanticColors.success,
          ),
        ),
      ],
    );
  }
}
