import 'package:flutter/material.dart';

import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../jobs/domain/entities/job.dart';

class ApplyJobSummaryCard extends StatelessWidget {
  const ApplyJobSummaryCard({required this.job, super.key});

  final Job job;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(job.title, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: AppSpacing.xs),
          Text(job.company.name, style: Theme.of(context).textTheme.bodyMedium),
          const SizedBox(height: AppSpacing.md),
          SalaryLabel(salary: job.salaryLabel),
          const SizedBox(height: AppSpacing.md),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [
              LocationLabel(location: job.locationLabel),
              WorkTypeChip(label: job.workLocationLabel),
              WorkTypeChip(label: job.typeLabel, icon: Icons.schedule_rounded),
            ],
          ),
        ],
      ),
    );
  }
}
