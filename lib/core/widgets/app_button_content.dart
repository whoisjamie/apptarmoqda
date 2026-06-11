import 'package:flutter/material.dart';

import '../../app/localization/app_localizations.dart';
import '../../app/theme/app_spacing.dart';

class AppButtonContent extends StatelessWidget {
  const AppButtonContent({
    required this.label,
    required this.isLoading,
    this.icon,
    this.progressColor,
    super.key,
  });

  final String label;
  final bool isLoading;
  final IconData? icon;
  final Color? progressColor;

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 200),
      child: KeyedSubtree(
        key: ValueKey(isLoading),
        child: isLoading ? _buildSpinner(context) : _buildLabel(context),
      ),
    );
  }

  Widget _buildSpinner(BuildContext context) {
    return SizedBox.square(
      dimension: 20,
      child: CircularProgressIndicator(
        strokeWidth: 2,
        valueColor: AlwaysStoppedAnimation(
          progressColor ?? Theme.of(context).colorScheme.onPrimary,
        ),
      ),
    );
  }

  Widget _buildLabel(BuildContext context) {
    if (icon == null) {
      return Text(context.tr(label));
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 20),
        const SizedBox(width: AppSpacing.sm),
        Flexible(child: Text(context.tr(label))),
      ],
    );
  }
}
