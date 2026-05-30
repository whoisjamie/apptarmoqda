import 'package:flutter/material.dart';

import '../../../../app/localization/app_localizations.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/widgets.dart';
import '../../domain/entities/resume.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({
    required this.resume,
    this.onAvatarTap,
    this.isUploadingAvatar = false,
    super.key,
  });

  final Resume resume;
  final VoidCallback? onAvatarTap;
  final bool isUploadingAvatar;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final headline = resume.basics.headline.isEmpty
        ? 'Headline qo‘shilmagan'
        : resume.basics.headline;

    return AppCard(
      child: Row(
        children: [
          InkWell(
            onTap: isUploadingAvatar ? null : onAvatarTap,
            borderRadius: BorderRadius.circular(36),
            child: CircleAvatar(
              radius: 34,
              backgroundColor: colorScheme.primaryContainer,
              child: isUploadingAvatar
                  ? const SizedBox(
                      width: 22,
                      height: 22,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : Text(
                      resume.basics.fullName.characters.first,
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(color: colorScheme.onPrimaryContainer),
                    ),
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  resume.basics.fullName,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  context.tr(headline),
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  context.tr(_metaLine),
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String get _metaLine {
    final parts = [
      resume.basics.region,
      resume.basics.address,
      resume.contact.phone,
      resume.contact.telegram,
      resume.email,
    ].where((item) => item.trim().isNotEmpty).toList();
    return parts.isEmpty
        ? 'Aloqa ma’lumotlari qo‘shilmagan'
        : parts.join(' · ');
  }
}
