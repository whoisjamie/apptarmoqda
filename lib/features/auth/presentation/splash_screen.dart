import 'package:flutter/material.dart';

import '../../../app/localization/app_localizations.dart';
import '../../../app/theme/app_radius.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../core/widgets/tarmoqda_scaffold.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return TarmoqdaScaffold(
      showAppBar: false,
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 84,
                height: 84,
                decoration: BoxDecoration(
                  color: colorScheme.primary,
                  borderRadius: AppRadius.circular(AppRadius.xl),
                ),
                child: Icon(
                  Icons.work_outline_rounded,
                  color: colorScheme.onPrimary,
                  size: 42,
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              Text(
                'TARMOQDA',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                context.tr('O‘zbekistondagi ish imkoniyatlari'),
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
