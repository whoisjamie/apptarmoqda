import 'package:flutter/material.dart';

import '../../../core/widgets/app_placeholder_view.dart';
import '../../../core/widgets/tarmoqda_scaffold.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const TarmoqdaScaffold(
      title: 'Home',
      body: AppPlaceholderView(
        title: 'Candidate home',
        message: 'Dashboard and recommended jobs will be connected here.',
        icon: Icons.dashboard_outlined,
      ),
    );
  }
}
