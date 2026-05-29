import 'package:flutter/material.dart';

import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/widgets.dart';

class ArchiveConversationSheet extends StatelessWidget {
  const ArchiveConversationSheet({
    required this.onArchive,
    this.isLoading = false,
    super.key,
  });

  final VoidCallback onArchive;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return AppBottomSheetContainer(
      title: 'Suhbatni arxivlash',
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const AppWarningBanner(
            title: 'Tasdiqlang',
            message: 'Bu suhbat inbox ro‘yxatidan arxivga o‘tkaziladi.',
          ),
          const SizedBox(height: AppSpacing.lg),
          PrimaryButton(
            label: 'Arxivlash',
            icon: Icons.archive_outlined,
            isLoading: isLoading,
            onPressed: onArchive,
          ),
          const SizedBox(height: AppSpacing.sm),
          SecondaryButton(
            label: 'Bekor qilish',
            onPressed: () => Navigator.of(context).pop(),
          ),
        ],
      ),
    );
  }
}
