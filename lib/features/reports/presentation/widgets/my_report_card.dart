import 'package:flutter/material.dart';

import '../../../../app/localization/app_localizations.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/widgets.dart';
import '../../domain/entities/report.dart';

class MyReportCard extends StatelessWidget {
  const MyReportCard({required this.report, super.key});

  final Report report;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.tr(report.targetType.label),
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [
              StatusBadge(
                label: report.category.label,
                icon: Icons.flag_outlined,
              ),
              StatusBadge(
                label: report.status,
                icon: Icons.fact_check_outlined,
              ),
              if (report.createdAt.isNotEmpty)
                StatusBadge(
                  label: report.createdAt,
                  icon: Icons.schedule_rounded,
                ),
            ],
          ),
        ],
      ),
    );
  }
}
