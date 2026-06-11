import 'package:flutter/material.dart';

import '../../app/localization/app_localizations.dart';
import '../../app/theme/app_spacing.dart';
import 'app_card.dart';
import 'company_avatar.dart';
import 'location_label.dart';
import 'salary_label.dart';
import 'save_job_button.dart';
import 'verified_badge.dart';
import 'work_type_chip.dart';

class JobCard extends StatelessWidget {
  const JobCard({
    this.title = 'Android Developer',
    this.companyName = 'Uzum Market',
    this.location = 'Toshkent',
    this.salary = '8 000 000–14 000 000 so‘m',
    this.workType = 'Hybrid',
    this.jobType = 'To‘liq stavka',
    this.experience = '2+ yil',
    this.isVerified = true,
    this.isSaved = false,
    this.logoUrl,
    this.heroTag,
    this.onTap,
    this.onSaveTap,
    super.key,
  });

  final String title;
  final String companyName;
  final String location;
  final String salary;
  final String workType;
  final String jobType;
  final String experience;
  final bool isVerified;
  final bool isSaved;
  final String? logoUrl;
  final Object? heroTag;
  final VoidCallback? onTap;
  final VoidCallback? onSaveTap;

  @override
  Widget build(BuildContext context) {
    final displayCompanyName = context.trKnown(companyName);

    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CompanyAvatar(
                name: displayCompanyName,
                logoUrl: logoUrl,
                heroTag: heroTag,
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.trKnown(title),
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Wrap(
                      crossAxisAlignment: WrapCrossAlignment.center,
                      spacing: AppSpacing.sm,
                      runSpacing: AppSpacing.xs,
                      children: [
                        Text(
                          displayCompanyName,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                        if (isVerified) const VerifiedBadge(),
                      ],
                    ),
                  ],
                ),
              ),
              SaveJobButton(isSaved: isSaved, onTap: onSaveTap),
            ],
          ),
          const SizedBox(height: AppSpacing.md),
          SalaryLabel(salary: salary),
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              LocationLabel(location: location),
              WorkTypeChip(label: workType),
              WorkTypeChip(label: jobType, icon: Icons.schedule_rounded),
              WorkTypeChip(label: experience, icon: Icons.timeline_rounded),
            ],
          ),
        ],
      ),
    );
  }
}
