import 'package:flutter/material.dart';

import '../../../../app/localization/app_localizations.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/widgets.dart';
import '../../domain/entities/resume_experience.dart';

class ExperienceCard extends StatelessWidget {
  const ExperienceCard({
    required this.experience,
    this.onEdit,
    this.onDelete,
    super.key,
  });

  final ResumeExperience experience;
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
                  experience.title.isEmpty
                      ? context.tr('Lavozim')
                      : experience.title,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              IconButton(
                tooltip: context.tr('Tahrirlash'),
                onPressed: onEdit,
                icon: const Icon(Icons.edit_outlined),
              ),
              IconButton(
                tooltip: context.tr('O‘chirish'),
                onPressed: onDelete,
                icon: const Icon(Icons.delete_outline_rounded),
              ),
            ],
          ),
          Text(
            experience.company.isEmpty
                ? context.tr('Kompaniya')
                : experience.company,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(_period(context), style: Theme.of(context).textTheme.bodySmall),
          if (experience.desc.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.sm),
            Text(experience.desc, style: Theme.of(context).textTheme.bodySmall),
          ],
        ],
      ),
    );
  }

  String _period(BuildContext context) {
    final start = experience.start?.toString() ?? context.tr('Boshlanish');
    final end = experience.current
        ? context.tr('Hozir')
        : experience.end?.toString() ?? '';
    final location = experience.location;
    return [start, end, location].where((item) => item.isNotEmpty).join(' · ');
  }
}
