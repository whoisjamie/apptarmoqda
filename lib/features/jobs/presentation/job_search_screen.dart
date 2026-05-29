import 'package:flutter/material.dart';

import '../../../core/widgets/app_placeholder_view.dart';
import '../../../core/widgets/tarmoqda_scaffold.dart';

class JobSearchScreen extends StatelessWidget {
  const JobSearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const TarmoqdaScaffold(
      title: 'Search',
      body: AppPlaceholderView(
        title: 'Job search',
        message: 'Guest job search and job details will be connected here.',
        icon: Icons.manage_search_rounded,
      ),
    );
  }
}
