import 'package:flutter/material.dart';

import '../../app/theme/app_spacing.dart';
import 'app_button_content.dart';

class AppTextButton extends StatelessWidget {
  const AppTextButton({
    required this.label,
    required this.onPressed,
    this.icon,
    this.isLoading = false,
    this.fullWidth = false,
    super.key,
  });

  final String label;
  final IconData? icon;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool fullWidth;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: fullWidth ? double.infinity : null,
      height: AppSpacing.compactControlHeight,
      child: TextButton(
        onPressed: isLoading ? null : onPressed,
        child: AppButtonContent(
          label: label,
          icon: icon,
          isLoading: isLoading,
          progressColor: Theme.of(context).colorScheme.primary,
        ),
      ),
    );
  }
}
