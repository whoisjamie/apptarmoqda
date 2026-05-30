import 'package:flutter/material.dart';

import '../../../../app/localization/app_localizations.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/widgets.dart';

class SafetyGuideCard extends StatelessWidget {
  const SafetyGuideCard({super.key});

  @override
  Widget build(BuildContext context) {
    const items = [
      'Hech qachon ishga kirish uchun pul to‘lamang.',
      'Pasport yoki karta ma’lumotlarini begonalarga yubormang.',
      'Shubhali ish beruvchini TARMOQDA orqali xabar qiling.',
      'Tasdiqlangan kompaniyalarga ustunlik bering.',
    ];

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(title: 'Xavfsiz ish qidirish'),
          const SizedBox(height: AppSpacing.md),
          for (final item in items) ...[
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.check_circle_outline_rounded, size: 20),
                const SizedBox(width: AppSpacing.sm),
                Expanded(child: Text(context.tr(item))),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
          ],
        ],
      ),
    );
  }
}
