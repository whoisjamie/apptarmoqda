import 'package:flutter/material.dart';

import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/widgets.dart';
import '../../domain/entities/resume_education.dart';

class EducationCard extends StatelessWidget {
  const EducationCard({
    required this.education,
    this.onEdit,
    this.onDelete,
    super.key,
  });

  final ResumeEducation education;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  education.school.isEmpty
                      ? 'O‘quv muassasasi'
                      : education.school,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              IconButton(
                tooltip: 'Tahrirlash',
                onPressed: onEdit,
                icon: const Icon(Icons.edit_outlined),
              ),
              IconButton(
                tooltip: 'O‘chirish',
                onPressed: onDelete,
                icon: const Icon(Icons.delete_outline_rounded),
              ),
            ],
          ),
          Text(
            [
              education.degree,
              education.field,
            ].where((item) => item.isNotEmpty).join(' · '),
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(_period, style: Theme.of(context).textTheme.bodySmall),
          if (education.desc.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.sm),
            Text(education.desc, style: Theme.of(context).textTheme.bodySmall),
          ],
        ],
      ),
    );
  }

  String get _period {
    final start = education.start?.toString() ?? '';
    final end = education.end?.toString() ?? '';
    return [
      start,
      end,
      education.grade,
    ].where((item) => item.isNotEmpty).join(' · ');
  }
}
