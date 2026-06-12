import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../app/theme/app_spacing.dart';
import 'animated_pressable.dart';
import 'app_button_content.dart';

class SecondaryButton extends StatelessWidget {
  const SecondaryButton({
    required this.label,
    required this.onPressed,
    this.icon,
    this.isLoading = false,
    this.fullWidth = true,
    super.key,
  });

  final String label;
  final IconData? icon;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool fullWidth;

  @override
  Widget build(BuildContext context) {
    final enabled = !isLoading && onPressed != null;

    return AnimatedPressable(
      enabled: enabled,
      child: SizedBox(
        width: fullWidth ? double.infinity : null,
        height: AppSpacing.controlHeight,
        child: OutlinedButton(
          onPressed: !enabled
              ? null
              : () {
                  HapticFeedback.selectionClick();
                  onPressed!();
                },
          child: AppButtonContent(
            label: label,
            icon: icon,
            isLoading: isLoading,
            progressColor: Theme.of(context).colorScheme.primary,
          ),
        ),
      ),
    );
  }
}
