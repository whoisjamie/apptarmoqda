import 'package:flutter/material.dart';

import '../../../../app/localization/app_localizations.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/widgets.dart';
import '../../domain/entities/application.dart';
import '../../domain/entities/application_stage.dart';

class ApplicationCard extends StatelessWidget {
  const ApplicationCard({required this.application, this.onTap, super.key});

  final CandidateApplication application;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  application.jobTitle,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              ApplicationStageBadge(stage: application.stage.value),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(application.companyName),
          const SizedBox(height: AppSpacing.md),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [
              if (application.salaryLabel.isNotEmpty)
                SalaryLabel(salary: application.salaryLabel),
              if (application.locationLabel.isNotEmpty)
                LocationLabel(location: application.locationLabel),
            ],
          ),
          if (application.appliedAt.isNotEmpty ||
              application.updatedAt.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.sm),
            Text(
              [
                if (application.appliedAt.isNotEmpty)
                  context.tr('Yuborilgan: ${application.appliedAt}'),
                if (application.updatedAt.isNotEmpty)
                  context.tr('Yangilangan: ${application.updatedAt}'),
              ].join(' · '),
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ],
      ),
    );
  }
}
