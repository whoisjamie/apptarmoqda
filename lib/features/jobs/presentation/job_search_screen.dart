import 'package:flutter/material.dart';

import '../../../app/theme/app_spacing.dart';
import '../../../core/widgets/widgets.dart';

class JobSearchScreen extends StatelessWidget {
  const JobSearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const TarmoqdaScaffold(
      title: 'Ish qidirish',
      showBackButton: false,
      body: _SearchPlaceholderBody(),
    );
  }
}

class _SearchPlaceholderBody extends StatelessWidget {
  const _SearchPlaceholderBody();

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        AppSearchField(onFilterTap: _noop),
        SizedBox(height: AppSpacing.md),
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: [
            WorkTypeChip(label: 'Hybrid'),
            WorkTypeChip(label: 'Toshkent', icon: Icons.location_on_outlined),
            WorkTypeChip(label: '2+ yil', icon: Icons.timeline_rounded),
          ],
        ),
        SizedBox(height: AppSpacing.sectionGap),
        SectionHeader(title: 'Mos vakansiyalar'),
        SizedBox(height: AppSpacing.md),
        JobCard(),
        SizedBox(height: AppSpacing.md),
        CompactJobCard(
          title: 'Flutter Developer',
          companyName: 'TARMOQDA',
          salary: 'Kelishiladi',
        ),
      ],
    );
  }

  static void _noop() {}
}
