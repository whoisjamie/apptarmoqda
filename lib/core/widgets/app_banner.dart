import 'package:flutter/material.dart';

import '../../app/localization/app_localizations.dart';
import '../../app/theme/app_radius.dart';
import '../../app/theme/app_semantic_colors.dart';
import '../../app/theme/app_spacing.dart';

class AppInfoBanner extends StatelessWidget {
  const AppInfoBanner({
    required this.title,
    required this.message,
    this.localizeMessage = true,
    this.action,
    super.key,
  });

  final String title;
  final String message;
  final bool localizeMessage;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return _AppBanner(
      title: title,
      message: message,
      localizeMessage: localizeMessage,
      icon: Icons.info_outline_rounded,
      backgroundColor: Theme.of(context).colorScheme.primaryContainer,
      foregroundColor: Theme.of(context).colorScheme.onPrimaryContainer,
      action: action,
    );
  }
}

class AppWarningBanner extends StatelessWidget {
  const AppWarningBanner({
    required this.title,
    required this.message,
    this.localizeMessage = true,
    this.action,
    super.key,
  });

  final String title;
  final String message;
  final bool localizeMessage;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return _AppBanner(
      title: title,
      message: message,
      localizeMessage: localizeMessage,
      icon: Icons.warning_amber_rounded,
      backgroundColor: context.semanticColors.warningContainer,
      foregroundColor: context.semanticColors.onWarningContainer,
      action: action,
    );
  }
}

class _AppBanner extends StatelessWidget {
  const _AppBanner({
    required this.title,
    required this.message,
    required this.icon,
    required this.backgroundColor,
    required this.foregroundColor,
    required this.localizeMessage,
    this.action,
  });

  final String title;
  final String message;
  final IconData icon;
  final Color backgroundColor;
  final Color foregroundColor;
  final bool localizeMessage;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: AppRadius.circular(AppRadius.md),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: foregroundColor),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.tr(title),
                  style: Theme.of(
                    context,
                  ).textTheme.titleSmall?.copyWith(color: foregroundColor),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  localizeMessage ? context.tr(message) : message,
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall?.copyWith(color: foregroundColor),
                ),
                if (action != null) ...[
                  const SizedBox(height: AppSpacing.sm),
                  action!,
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
