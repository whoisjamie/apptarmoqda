import 'package:flutter/material.dart';

import '../../app/localization/app_localizations.dart';
import '../../app/theme/app_colors.dart';
import '../../app/theme/app_spacing.dart';

class SalaryLabel extends StatelessWidget {
  const SalaryLabel({required this.salary, this.compact = false, super.key});

  final String salary;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(Icons.payments_outlined, size: 18, color: AppColors.salary),
        const SizedBox(width: AppSpacing.xs),
        Flexible(
          child: Text(
            context.trKnown(salary),
            overflow: TextOverflow.ellipsis,
            style:
                (compact
                        ? Theme.of(context).textTheme.labelLarge
                        : Theme.of(context).textTheme.titleMedium)
                    ?.copyWith(color: AppColors.salary),
          ),
        ),
      ],
    );
  }
}
