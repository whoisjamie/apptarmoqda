import 'package:flutter/material.dart';

import '../../../app/theme/app_spacing.dart';
import '../../../core/widgets/widgets.dart';

class SavedJobsScreen extends StatelessWidget {
  const SavedJobsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const TarmoqdaScaffold(
      title: 'Saqlanganlar',
      showBackButton: false,
      body: _SavedPlaceholderBody(),
    );
  }
}

class _SavedPlaceholderBody extends StatelessWidget {
  const _SavedPlaceholderBody();

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: const [
        ScreenHeader(
          title: 'Saqlangan ishlar',
          subtitle: 'Yoqqan vakansiyalar shu yerda ko‘rinadi.',
        ),
        SizedBox(height: AppSpacing.lg),
        JobCard(isSaved: true),
        SizedBox(height: AppSpacing.lg),
        AppInfoBanner(
          title: 'Saqlash tayyor',
          message:
              'API ulanmaguncha bu ekran faqat UI namunasi sifatida turadi.',
        ),
      ],
    );
  }
}
