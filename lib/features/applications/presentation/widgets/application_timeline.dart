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
    final stages = currentStage == ApplicationStage.rejected
        ? const [ApplicationStage.applied, ApplicationStage.rejected]
        : ApplicationStage.values
              .where((stage) => stage != ApplicationStage.rejected)
              .toList();

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.tr('Jarayon'),
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: AppSpacing.md),
          for (var index = 0; index < stages.length; index++)
            _TimelineRow(
              stage: stages[index],
              isReached: _isReached(stages[index]),
              isCurrent: stages[index] == currentStage,
              showConnector: index < stages.length - 1,
            ),
        ],
      ),
    );
  }

  bool _isReached(ApplicationStage stage) {
    if (currentStage == ApplicationStage.rejected) {
      return stage == ApplicationStage.applied ||
          stage == ApplicationStage.rejected;
    }
    return ApplicationStage.values.indexOf(stage) <=
        ApplicationStage.values.indexOf(currentStage);
  }
}

class _TimelineRow extends StatelessWidget {
  const _TimelineRow({
    required this.stage,
    required this.isReached,
    required this.isCurrent,
    required this.showConnector,
  });

  final ApplicationStage stage;
  final bool isReached;
  final bool isCurrent;
  final bool showConnector;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final isRejected = stage == ApplicationStage.rejected;
    final backgroundColor = isRejected
        ? colorScheme.error
        : isCurrent
        ? colorScheme.tertiary
        : isReached
        ? colorScheme.primary
        : colorScheme.surfaceContainerHigh;
    final foregroundColor = isReached
        ? isRejected
              ? colorScheme.onError
              : isCurrent
              ? colorScheme.onTertiary
              : colorScheme.onPrimary
        : colorScheme.outline;

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 32,
            child: Column(
              children: [
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: backgroundColor,
                    shape: BoxShape.circle,
                    border: isReached
                        ? null
                        : Border.all(color: colorScheme.outlineVariant),
                  ),
                  child: Icon(
                    isReached
                        ? Icons.check_rounded
                        : Icons.radio_button_unchecked_rounded,
                    size: 17,
                    color: foregroundColor,
                  ),
                ),
                if (showConnector)
                  Expanded(
                    child: Container(
                      width: 2,
                      color: isReached
                          ? colorScheme.primary
                          : colorScheme.outlineVariant,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(
                top: AppSpacing.xs,
                bottom: AppSpacing.lg,
              ),
              child: ApplicationStageBadge(stage: stage.value),
            ),
          ),
        ],
      ),
    );
  }
}
