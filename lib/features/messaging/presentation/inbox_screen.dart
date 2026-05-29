import 'package:flutter/material.dart';

import '../../../app/theme/app_spacing.dart';
import '../../../core/widgets/widgets.dart';

class InboxScreen extends StatelessWidget {
  const InboxScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return TarmoqdaScaffold(
      title: 'Xabarlar',
      showBackButton: false,
      body: ListView(
        children: [
          const ScreenHeader(
            title: 'Xabarlar',
            subtitle: 'Ish beruvchilar bilan suhbatlar shu yerda bo‘ladi.',
          ),
          const SizedBox(height: AppSpacing.lg),
          AppCard(
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: Theme.of(
                    context,
                  ).colorScheme.primaryContainer,
                  child: Icon(
                    Icons.business_rounded,
                    color: Theme.of(context).colorScheme.onPrimaryContainer,
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Uzum Market',
                        style: Theme.of(context).textTheme.titleSmall,
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        'Android Developer vakansiyasi bo‘yicha xabarlar shu yerda ko‘rinadi.',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                const StatusBadge(label: 'Yangi'),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          const AppEmptyState(
            title: 'Hozircha boshqa suhbat yo‘q',
            message:
                'Arizalaringiz bo‘yicha xabarlar kelganda shu yerda chiqadi.',
            icon: Icons.forum_outlined,
          ),
        ],
      ),
    );
  }
}
