import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/route_names.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../auth/presentation/controllers/auth_controller.dart';
import '../../../auth/presentation/controllers/auth_state.dart';
import '../widgets/settings_section.dart';
import '../widgets/settings_tile.dart';

class AccountSettingsScreen extends ConsumerWidget {
  const AccountSettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authControllerProvider);

    if (authState.status == AuthStatus.unknown) {
      return const TarmoqdaScaffold(
        title: 'Akkaunt',
        body: AppLoadingView(message: 'Sessiya tekshirilmoqda...'),
      );
    }

    if (!authState.isAuthenticated) {
      return TarmoqdaScaffold(
        title: 'Akkaunt',
        body: ListView(
          children: [
            const AppEmptyState(
              title: 'Tizimga kiring',
              message:
                  'Akkaunt va sessiya ma’lumotlarini ko‘rish uchun kiring.',
              icon: Icons.lock_outline_rounded,
            ),
            const SizedBox(height: AppSpacing.lg),
            PrimaryButton(
              label: 'Kirish',
              onPressed: () => context.go(RoutePaths.signIn),
            ),
            const SizedBox(height: AppSpacing.sm),
            SecondaryButton(
              label: 'Ish qidirish',
              onPressed: () => context.go(RoutePaths.search),
            ),
          ],
        ),
      );
    }

    return TarmoqdaScaffold(
      title: 'Akkaunt',
      body: ListView(
        children: [
          const ScreenHeader(
            title: 'Akkaunt va sessiya',
            subtitle: 'Mobil sessiyangiz xavfsiz saqlanadi.',
          ),
          const SizedBox(height: AppSpacing.lg),
          const AppInfoBanner(
            title: 'Sessiya xavfsizligi',
            message:
                'Kirish tokenlari qurilmaning xavfsiz xotirasida saqlanadi. Parol saqlanmaydi.',
          ),
          const SizedBox(height: AppSpacing.lg),
          SettingsSection(
            title: 'Akkaunt ma’lumotlari',
            children: [
              SettingsTile(
                icon: Icons.phone_outlined,
                title: 'Telefon',
                subtitle: authState.phone.isEmpty
                    ? 'Profil orqali yangilanadi'
                    : authState.phone,
              ),
              const SettingsTile(
                icon: Icons.delete_outline_rounded,
                title: 'Hisobni o‘chirish',
                subtitle: 'Keyingi versiyada qo‘shiladi',
                enabled: false,
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.sectionGap),
          DangerButton(
            label: 'Tizimdan chiqish',
            icon: Icons.logout_rounded,
            onPressed: () async {
              await ref.read(authControllerProvider.notifier).signOut();
              if (context.mounted) context.go(RoutePaths.auth);
            },
          ),
        ],
      ),
    );
  }
}
