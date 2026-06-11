import 'package:flutter/material.dart';

import '../../../../core/widgets/widgets.dart';
import '../../../jobs/domain/entities/job.dart';

class SavedJobCard extends StatelessWidget {
  const SavedJobCard({
    required this.job,
    this.isRemoving = false,
    this.onTap,
    this.onRemove,
    super.key,
  });

  final Job job;
  final bool isRemoving;
  final VoidCallback? onTap;
  final VoidCallback? onRemove;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: isRemoving ? 0.65 : 1,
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
        isSaved: true,
        onTap: onTap,
        onSaveTap: isRemoving ? null : onRemove,
      ),
    );
  }
}
