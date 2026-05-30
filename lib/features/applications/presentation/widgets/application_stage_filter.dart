import 'package:flutter/material.dart';

import '../../../../app/localization/app_localizations.dart';
import '../../domain/entities/application_stage.dart';

class ApplicationStageFilter extends StatelessWidget {
  const ApplicationStageFilter({
    required this.selectedStage,
    required this.onChanged,
    super.key,
  });

  final ApplicationStage? selectedStage;
  final ValueChanged<ApplicationStage?> onChanged;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: FilterChip(
              label: Text(context.tr('Barchasi')),
              selected: selectedStage == null,
              onSelected: (_) => onChanged(null),
            ),
          ),
          ...ApplicationStage.values.map(
            (stage) => Padding(
              padding: const EdgeInsets.only(right: 8),
              child: FilterChip(
                label: Text(context.tr(stage.label)),
                selected: selectedStage == stage,
                onSelected: (_) => onChanged(stage),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
