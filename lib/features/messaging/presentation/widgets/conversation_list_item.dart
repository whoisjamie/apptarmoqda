import 'package:flutter/material.dart';

import '../../../../app/localization/app_localizations.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/widgets.dart';
import '../../domain/entities/conversation.dart';

class ConversationListItem extends StatelessWidget {
  const ConversationListItem({
    required this.conversation,
    required this.onTap,
    super.key,
  });

  final Conversation conversation;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final hasUnread = conversation.unreadCount > 0;

    return AppCard(
      onTap: onTap,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            backgroundColor: colorScheme.primaryContainer,
            child: Text(
              conversation.title.isEmpty
                  ? 'T'
                  : conversation.title.substring(0, 1).toUpperCase(),
              style: TextStyle(color: colorScheme.onPrimaryContainer),
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        conversation.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ),
                    if (conversation.updatedAt.isNotEmpty)
                      Text(
                        conversation.updatedAt,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                  ],
                ),
                if (conversation.jobTitle.isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    conversation.jobTitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(
                      context,
                    ).textTheme.bodySmall?.copyWith(color: colorScheme.primary),
                  ),
                ],
                const SizedBox(height: AppSpacing.sm),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        conversation.lastMessagePreview.isEmpty
                            ? context.tr('Hali xabar yo‘q')
                            : conversation.lastMessagePreview,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: colorScheme.onSurfaceVariant,
                          fontWeight: hasUnread ? FontWeight.w600 : null,
                        ),
                      ),
                    ),
                    if (hasUnread) ...[
                      const SizedBox(width: AppSpacing.sm),
                      StatusBadge(label: conversation.unreadCount.toString()),
                    ],
                  ],
                ),
                if (conversation.isArchived) ...[
                  const SizedBox(height: AppSpacing.sm),
                  const StatusBadge(
                    label: 'Arxiv',
                    icon: Icons.archive_outlined,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
