import 'package:flutter/material.dart';

import '../../app/localization/app_localizations.dart';
import '../../app/theme/app_radius.dart';
import '../../app/theme/app_spacing.dart';
import 'app_card.dart';
import 'salary_label.dart';

class CompactJobCard extends StatelessWidget {
  const CompactJobCard({
    this.title = 'Android Developer',
    this.companyName = 'Uzum Market',
    this.salary = '8 000 000–14 000 000 so‘m',
    this.onTap,
    super.key,
  });

  final String title;
  final String companyName;
  final String salary;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return AppCard(
      onTap: onTap,
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: colorScheme.primaryContainer,
              borderRadius: AppRadius.circular(AppRadius.md),
            ),
            child: Icon(
              Icons.work_outline_rounded,
              color: colorScheme.onPrimaryContainer,
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.trKnown(title),
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  context.trKnown(companyName),
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: AppSpacing.xs),
                SalaryLabel(salary: salary, compact: true),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
