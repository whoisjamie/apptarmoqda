import 'package:flutter/material.dart';

import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/widgets.dart';
import '../../domain/entities/company.dart';

class CompanyHeader extends StatelessWidget {
  const CompanyHeader({required this.company, super.key});

  final Company company;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 30,
                backgroundColor: colorScheme.primaryContainer,
                child: Text(
                  company.name.isEmpty
                      ? 'T'
                      : company.name.substring(0, 1).toUpperCase(),
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: colorScheme.onPrimaryContainer,
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      company.name,
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    if (company.isVerified)
                      const VerifiedBadge()
                    else
                      StatusBadge(
                        label: company.verificationStatus.label,
                        icon: Icons.info_outline_rounded,
                      ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [
              StatusBadge(label: company.industry, icon: Icons.business_center),
              StatusBadge(label: company.location, icon: Icons.place_outlined),
              StatusBadge(label: company.size, icon: Icons.groups_outlined),
              if (company.openJobsCount > 0)
                StatusBadge(
                  label: '${company.openJobsCount} ochiq vakansiya',
                  icon: Icons.work_outline_rounded,
                ),
            ],
          ),
        ],
      ),
    );
  }
}
