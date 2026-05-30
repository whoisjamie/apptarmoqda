import 'package:flutter/material.dart';

import '../../../../app/localization/app_localizations.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/widgets.dart';
import '../../domain/entities/application_stage.dart';

class ApplicationTimeline extends StatelessWidget {
  const ApplicationTimeline({required this.currentStage, super.key});

  final ApplicationStage currentStage;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.tr('Jarayon'),
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: AppSpacing.md),
          ...ApplicationStage.values.map(
            (stage) => Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: Row(
                children: [
                  Icon(
                    _isReached(stage)
                        ? Icons.check_circle_rounded
                        : Icons.radio_button_unchecked_rounded,
                    color: _isReached(stage)
                        ? Theme.of(context).colorScheme.primary
                        : Theme.of(context).colorScheme.outline,
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  ApplicationStageBadge(stage: stage.value),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  bool _isReached(ApplicationStage stage) {
    return ApplicationStage.values.indexOf(stage) <=
        ApplicationStage.values.indexOf(currentStage);
  }
}
