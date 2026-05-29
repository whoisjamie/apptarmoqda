import 'package:flutter/material.dart';

import '../../../core/widgets/app_placeholder_view.dart';
import '../../../core/widgets/tarmoqda_scaffold.dart';

class InboxScreen extends StatelessWidget {
  const InboxScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const TarmoqdaScaffold(
      title: 'Inbox',
      body: AppPlaceholderView(
        title: 'Messages',
        message: 'Conversation list and polling will be connected here.',
        icon: Icons.forum_outlined,
      ),
    );
  }
}
