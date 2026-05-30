import 'package:flutter/material.dart';

import '../../../../app/localization/app_localizations.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/widgets.dart';
import '../../domain/entities/resume_job_preferences.dart';

class JobPreferencesCard extends StatelessWidget {
  const JobPreferencesCard({required this.preferences, this.onTap, super.key});

  final ResumeJobPreferences preferences;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final parts = [
      preferences.jobtype,
      preferences.field,
      preferences.location,
      if (preferences.remote) 'Masofaviy',
    ].where((item) => item.trim().isNotEmpty).toList();

    return AppCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.tune_rounded,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  context.tr('Ish xohishlari'),
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              const Icon(Icons.chevron_right_rounded),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            parts.isEmpty
                ? context.tr('Hali to‘ldirilmagan')
                : parts.map(context.tr).join(' · '),
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          if (preferences.min != null || preferences.max != null) ...[
            const SizedBox(height: AppSpacing.xs),
            Text(
              '${preferences.min ?? 0} - ${preferences.max ?? 0} so‘m',
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ],
      ),
    );
  }
}
