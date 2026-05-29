import 'package:flutter/material.dart';

import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/widgets.dart';

class ScreeningQuestionCard extends StatelessWidget {
  const ScreeningQuestionCard({
    required this.question,
    required this.controller,
    super.key,
  });

  final String question;
  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(question, style: Theme.of(context).textTheme.titleSmall),
          const SizedBox(height: AppSpacing.md),
          AppTextField(label: 'Javob', controller: controller),
        ],
      ),
    );
  }
}
