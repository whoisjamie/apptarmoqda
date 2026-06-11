import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/route_names.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../jobs/domain/entities/job.dart';

class CompanyJobsSection extends StatelessWidget {
  const CompanyJobsSection({required this.jobs, super.key});

  final List<Job> jobs;

  @override
  Widget build(BuildContext context) {
    if (jobs.isEmpty) {
      return const AppEmptyState(
        title: 'Ochiq vakansiya yo‘q',
        message: 'Bu kompaniyada hozircha ochiq vakansiya yo‘q.',
        icon: Icons.work_off_outlined,
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(title: 'Ochiq vakansiyalar'),
        const SizedBox(height: AppSpacing.md),
        for (final job in jobs) ...[
          JobCard(
            title: job.title,
            companyName: job.company.name,
            logoUrl: job.company.logoUrl,
            heroTag: 'job-logo-${job.id}',
            location: job.locationLabel,
            salary: job.salaryLabel,
            workType: job.workLocationLabel,
            jobType: job.typeLabel,
            experience: job.experienceLabel,
            isVerified: job.company.isVerified,
            isSaved: job.isSaved,
            onTap: () => context.push(RoutePaths.jobDetail(job.id)),
          ),
          const SizedBox(height: AppSpacing.md),
        ],
      ],
    );
  }
}
