import 'package:flutter/material.dart';

import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/widgets.dart';
import '../controllers/auth_state.dart';

class AuthMessageBanner extends StatelessWidget {
  const AuthMessageBanner({required this.state, super.key});

  final AuthState state;

  @override
  Widget build(BuildContext context) {
    if (state.errorMessage != null) {
      return Padding(
        padding: const EdgeInsets.only(bottom: AppSpacing.md),
        child: AppWarningBanner(title: 'Diqqat', message: state.errorMessage!),
      );
    }

    if (state.successMessage != null) {
      return Padding(
        padding: const EdgeInsets.only(bottom: AppSpacing.md),
        child: AppInfoBanner(title: 'Tayyor', message: state.successMessage!),
      );
    }

    return const SizedBox.shrink();
  }
}
