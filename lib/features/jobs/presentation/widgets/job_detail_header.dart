import 'package:flutter/material.dart';

import '../../../../app/localization/app_localizations.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/widgets.dart';
import '../../domain/entities/job.dart';

class JobDetailHeader extends StatelessWidget {
  const JobDetailHeader({
    required this.job,
    required this.onSaveTap,
    required this.onShareTap,
    required this.onReportTap,
    this.isSaving = false,
    super.key,
  });

  final Job job;
  final bool isSaving;
  final VoidCallback onSaveTap;
  final VoidCallback onShareTap;
  final VoidCallback onReportTap;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  context.trKnown(job.title),
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              SaveJobButton(
                isSaved: job.isSaved,
                onTap: isSaving ? null : onSaveTap,
              ),
              IconButton(
                tooltip: context.tr('Ulashish'),
                onPressed: onShareTap,
                icon: const Icon(Icons.ios_share_rounded),
              ),
              IconButton(
                tooltip: context.tr('Shikoyat qilish'),
                onPressed: onReportTap,
                icon: const Icon(Icons.flag_outlined),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              CompanyAvatar(
                name: context.trKnown(job.company.name),
                logoUrl: job.company.logoUrl,
                heroTag: 'job-logo-${job.id}',
                size: 40,
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.xs,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      context.trKnown(job.company.name),
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    if (job.company.isVerified) const VerifiedBadge(),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          SalaryLabel(salary: job.salaryLabel),
          const SizedBox(height: AppSpacing.md),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [
              LocationLabel(location: job.locationLabel),
              WorkTypeChip(label: job.workLocationLabel),
              WorkTypeChip(label: job.typeLabel, icon: Icons.schedule_rounded),
              WorkTypeChip(
                label: job.experienceLabel,
                icon: Icons.timeline_rounded,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
