import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/route_names.dart';
import '../../../../app/theme/app_radius.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/widgets.dart';

class AuthEntryScreen extends StatelessWidget {
  const AuthEntryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return TarmoqdaScaffold(
      showAppBar: false,
      body: ListView(
        children: [
          const SizedBox(height: AppSpacing.xxl),
          Align(
            alignment: Alignment.centerLeft,
            child: Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: colorScheme.primaryContainer,
                borderRadius: AppRadius.circular(AppRadius.lg),
              ),
              child: Icon(
                Icons.hub_rounded,
                color: colorScheme.primary,
                size: 36,
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          const ScreenHeader(
            title: 'Ish qidirishni boshlang',
            subtitle:
                'TARMOQDA orqali O‘zbekistondagi mos vakansiyalarni toping.',
          ),
          const SizedBox(height: AppSpacing.xl),
          AppCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                PrimaryButton(
                  label: 'Telefon orqali ro‘yxatdan o‘tish',
                  icon: Icons.phone_iphone_rounded,
                  onPressed: () => context.go(RoutePaths.authPhone),
                ),
                const SizedBox(height: AppSpacing.sm),
                SecondaryButton(
                  label: 'Tizimga kirish',
                  icon: Icons.login_rounded,
                  onPressed: () => context.go(RoutePaths.signIn),
                ),
                const SizedBox(height: AppSpacing.sm),
                AppTextButton(
                  label: 'Mehmon sifatida ko‘rish',
                  icon: Icons.search_rounded,
                  fullWidth: true,
                  onPressed: () => context.go(RoutePaths.home),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
