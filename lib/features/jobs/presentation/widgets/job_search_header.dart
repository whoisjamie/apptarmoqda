import 'package:flutter/material.dart';

import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/widgets.dart';

class JobSearchHeader extends StatelessWidget {
  const JobSearchHeader({
    required this.onSubmitted,
    required this.onFilterTap,
    this.initialValue,
    super.key,
  });

  final String? initialValue;
  final ValueChanged<String> onSubmitted;
  final VoidCallback onFilterTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const ScreenHeader(
          title: 'Ish qidirish',
          subtitle: 'Kalit so‘z, format va maosh bo‘yicha mos ishlarni toping.',
        ),
        const SizedBox(height: AppSpacing.lg),
        AppSearchField(
          hintText: 'Lavozim yoki kompaniya',
          onSubmitted: onSubmitted,
          onFilterTap: onFilterTap,
        ),
      ],
    );
  }
}
