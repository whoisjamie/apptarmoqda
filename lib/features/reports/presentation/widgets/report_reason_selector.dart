import 'package:flutter/material.dart';

import '../../../../app/localization/app_localizations.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../domain/entities/report_category.dart';

class ReportReasonSelector extends StatelessWidget {
  const ReportReasonSelector({
    required this.selected,
    required this.onChanged,
    super.key,
  });

  final ReportCategory selected;
  final ValueChanged<ReportCategory> onChanged;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.sm,
      children: [
        for (final category in ReportCategory.values)
          ChoiceChip(
            label: Text(context.tr(category.label)),
            selected: selected == category,
            onSelected: (_) => onChanged(category),
          ),
      ],
    );
  }
}
