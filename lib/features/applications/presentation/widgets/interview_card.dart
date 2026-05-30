import 'package:flutter/material.dart';

import '../../../../app/localization/app_localizations.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/widgets.dart';
import '../../domain/entities/interview.dart';

class InterviewCard extends StatelessWidget {
  const InterviewCard({required this.interview, super.key});

  final Interview interview;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            interview.title.isEmpty ? context.tr('Suhbat') : interview.title,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [
              if (interview.type.isNotEmpty)
                StatusBadge(
                  label: interview.type,
                  icon: Icons.video_call_outlined,
                ),
              if (interview.scheduledAt.isNotEmpty)
                StatusBadge(
                  label: interview.scheduledAt,
                  icon: Icons.event_outlined,
                ),
              if (interview.duration.isNotEmpty)
                StatusBadge(
                  label: interview.duration,
                  icon: Icons.timer_outlined,
                ),
              if (interview.location.isNotEmpty)
                StatusBadge(
                  label: interview.location,
                  icon: Icons.place_outlined,
                ),
            ],
          ),
        ],
      ),
    );
  }
}
