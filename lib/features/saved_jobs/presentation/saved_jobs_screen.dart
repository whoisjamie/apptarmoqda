import 'package:flutter/material.dart';

import '../../../core/widgets/app_placeholder_view.dart';
import '../../../core/widgets/tarmoqda_scaffold.dart';

class SavedJobsScreen extends StatelessWidget {
  const SavedJobsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const TarmoqdaScaffold(
      title: 'Saved',
      body: AppPlaceholderView(
        title: 'Saved jobs',
        message: 'Candidate saved jobs will be connected here.',
        icon: Icons.bookmark_added_outlined,
      ),
    );
  }
}
