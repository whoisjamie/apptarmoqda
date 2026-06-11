import 'package:flutter/material.dart';

import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../jobs/domain/entities/job.dart';

class RecommendedJobsSection extends StatelessWidget {
  const RecommendedJobsSection({
    required this.jobs,
    this.savingJobId,
    this.onJobTap,
    this.onSaveTap,
    super.key,
  });

  final List<Job> jobs;
  final String? savingJobId;
  final ValueChanged<Job>? onJobTap;
  final ValueChanged<Job>? onSaveTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SectionHeader(title: 'Tavsiya etilgan ishlar'),
        const SizedBox(height: AppSpacing.md),
        if (jobs.isEmpty)
          const AppEmptyState(
            title: 'Tavsiyalar topilmadi',
            message: 'Yangi mos vakansiyalar paydo bo‘lsa shu yerda chiqadi.',
            icon: Icons.work_outline_rounded,
          )
        else
          ...jobs.map(
            (job) => Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.md),
              child: JobCard(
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
                isSaved: savingJobId == job.id ? !job.isSaved : job.isSaved,
                onTap: () => onJobTap?.call(job),
                onSaveTap: () => onSaveTap?.call(job),
              ),
            ),
          ),
      ],
    );
  }
}
