import 'package:flutter/material.dart';

import '../../../core/widgets/app_placeholder_view.dart';
import '../../../core/widgets/tarmoqda_scaffold.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const TarmoqdaScaffold(
      title: 'Profile',
      body: AppPlaceholderView(
        title: 'Candidate profile',
        message: 'Profile, resume, and settings entry points will live here.',
        icon: Icons.account_circle_outlined,
      ),
    );
  }
}
