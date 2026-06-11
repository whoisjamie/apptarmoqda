import 'package:flutter/material.dart';

import '../../app/localization/app_localizations.dart';
import '../../app/theme/app_radius.dart';
import '../../app/theme/app_semantic_colors.dart';
import '../../app/theme/app_spacing.dart';

class StatusBadge extends StatelessWidget {
  const StatusBadge({
    required this.label,
    this.icon,
    this.backgroundColor,
    this.foregroundColor,
    super.key,
  });

  final String label;
  final IconData? icon;
  final Color? backgroundColor;
  final Color? foregroundColor;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final effectiveBackground =
        backgroundColor ?? colorScheme.secondaryContainer;
    final effectiveForeground =
        foregroundColor ?? colorScheme.onSecondaryContainer;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: effectiveBackground,
        borderRadius: AppRadius.circular(AppRadius.pill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 14, color: effectiveForeground),
            const SizedBox(width: AppSpacing.xs),
          ],
          Text(
            context.trKnown(label),
            style: Theme.of(
              context,
            ).textTheme.labelMedium?.copyWith(color: effectiveForeground),
          ),
        ],
      ),
    );
  }
}

class ApplicationStageBadge extends StatelessWidget {
  const ApplicationStageBadge({required this.stage, super.key});

  final String stage;

  @override
  Widget build(BuildContext context) {
    final normalized = stage.toLowerCase();
    final config = _configFor(
      normalized,
      Theme.of(context).colorScheme,
      context.semanticColors,
    );

    return StatusBadge(
      label: config.label,
      icon: config.icon,
      backgroundColor: config.backgroundColor,
      foregroundColor: config.foregroundColor,
    );
  }

  _ApplicationStageConfig _configFor(
    String stage,
    ColorScheme colorScheme,
    AppSemanticColors semanticColors,
  ) {
    return switch (stage) {
      'applied' => _ApplicationStageConfig(
        label: 'Yuborilgan',
        icon: Icons.send_outlined,
        backgroundColor: colorScheme.primaryContainer,
        foregroundColor: colorScheme.onPrimaryContainer,
      ),
      'screening' => _ApplicationStageConfig(
        label: 'Ko‘rib chiqilmoqda',
        icon: Icons.manage_search_rounded,
        backgroundColor: colorScheme.secondaryContainer,
        foregroundColor: colorScheme.onSecondaryContainer,
      ),
      'interview' => _ApplicationStageConfig(
        label: 'Suhbat',
        icon: Icons.event_available_outlined,
        backgroundColor: semanticColors.warningContainer,
        foregroundColor: semanticColors.onWarningContainer,
      ),
      'offer' => _ApplicationStageConfig(
        label: 'Taklif',
        icon: Icons.workspace_premium_outlined,
        backgroundColor: semanticColors.successContainer,
        foregroundColor: semanticColors.onSuccessContainer,
      ),
      'hired' => _ApplicationStageConfig(
        label: 'Ishga qabul',
        icon: Icons.check_circle_outline_rounded,
        backgroundColor: semanticColors.successContainer,
        foregroundColor: semanticColors.onSuccessContainer,
      ),
      'rejected' => _ApplicationStageConfig(
        label: 'Rad etilgan',
        icon: Icons.cancel_outlined,
        backgroundColor: colorScheme.errorContainer,
        foregroundColor: colorScheme.onErrorContainer,
      ),
      _ => _ApplicationStageConfig(
        label: stage,
        icon: Icons.info_outline_rounded,
        backgroundColor: colorScheme.surfaceContainerHighest,
        foregroundColor: colorScheme.onSurfaceVariant,
      ),
    };
  }
}

class _ApplicationStageConfig {
  const _ApplicationStageConfig({
    required this.label,
    required this.icon,
    required this.backgroundColor,
    required this.foregroundColor,
  });

  final String label;
  final IconData icon;
  final Color backgroundColor;
  final Color foregroundColor;
}
