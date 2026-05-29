import 'package:flutter/material.dart';

import '../../../app/theme/app_spacing.dart';
import '../../../core/widgets/widgets.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return TarmoqdaScaffold(
      title: 'Bosh sahifa',
      showBackButton: false,
      body: ListView(
        children: [
          const ScreenHeader(
            title: 'Salom, Jamshid',
            subtitle: 'Bugun sizga mos ishlarni topishga tayyormiz.',
          ),
          const SizedBox(height: AppSpacing.lg),
          const AppSearchField(),
          const SizedBox(height: AppSpacing.sectionGap),
          const SectionHeader(title: 'Tavsiya qilingan ish'),
          const SizedBox(height: AppSpacing.md),
          const JobCard(),
          const SizedBox(height: AppSpacing.sectionGap),
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.assignment_outlined,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Text(
                        'Arizalar holati',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ),
                    const ApplicationStageBadge(stage: 'screening'),
                  ],
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  '2 ta ariza ko‘rib chiqilmoqda. Batafsil ekran keyingi bosqichda ulanadi.',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
