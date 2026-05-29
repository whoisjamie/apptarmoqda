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
