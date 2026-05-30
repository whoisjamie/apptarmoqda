import 'package:flutter/material.dart';

import '../../../../app/localization/app_localizations.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/widgets.dart';

class UploadResumeCard extends StatelessWidget {
  const UploadResumeCard({
    required this.resumeFileUrl,
    required this.onUploadTap,
    this.isUploading = false,
    super.key,
  });

  final String resumeFileUrl;
  final VoidCallback onUploadTap;
  final bool isUploading;

  @override
  Widget build(BuildContext context) {
    final hasFile = resumeFileUrl.trim().isNotEmpty;

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.description_outlined,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  context.tr('Rezyume fayli'),
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              StatusBadge(
                label: hasFile ? 'Yuklangan' : 'Yuklanmagan',
                backgroundColor: hasFile
                    ? Theme.of(context).colorScheme.primary
                    : Theme.of(context).colorScheme.outline,
                foregroundColor: hasFile
                    ? Theme.of(context).colorScheme.onPrimary
                    : Theme.of(context).colorScheme.surface,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            context.tr(
              hasFile
                  ? 'Fayl yuklangan. Yangi fayl yuklasangiz, u almashtiriladi.'
                  : 'PDF, DOC yoki DOCX fayl yuklang. Maksimal hajm 5MB.',
            ),
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: AppSpacing.lg),
          SecondaryButton(
            label: hasFile ? 'Faylni almashtirish' : 'Fayl yuklash',
            icon: Icons.upload_file_rounded,
            isLoading: isUploading,
            onPressed: onUploadTap,
          ),
        ],
      ),
    );
  }
}
