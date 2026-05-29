import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router/route_names.dart';
import '../../../app/theme/app_spacing.dart';
import '../../../core/widgets/widgets.dart';
import '../../auth/presentation/controllers/auth_controller.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return TarmoqdaScaffold(
      title: 'Profil',
      showBackButton: false,
      body: ListView(
        children: [
          AppCard(
            child: Row(
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: Theme.of(
                    context,
                  ).colorScheme.primaryContainer,
                  child: Icon(
                    Icons.person_rounded,
                    color: Theme.of(context).colorScheme.onPrimaryContainer,
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Jamshid Boynazarov',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        '+998 90 123 45 67',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          const AppCard(child: ProfileCompletionBar(value: 0.72)),
          const SizedBox(height: AppSpacing.lg),
          const SectionHeader(title: 'Profil sozlamalari'),
          const SizedBox(height: AppSpacing.md),
          const _ProfileMenuItem(
            icon: Icons.description_outlined,
            title: 'Rezyume',
            subtitle: 'Tajriba, ta’lim va ko‘nikmalar',
          ),
          SizedBox(height: AppSpacing.sm),
          const _ProfileMenuItem(
            icon: Icons.notifications_outlined,
            title: 'Bildirishnomalar',
            subtitle: 'Ish va xabar yangilanishlari',
          ),
          SizedBox(height: AppSpacing.sm),
          const _ProfileMenuItem(
            icon: Icons.language_rounded,
            title: 'Til',
            subtitle: 'O‘zbek tili',
          ),
          const SizedBox(height: AppSpacing.lg),
          DangerButton(
            label: 'Chiqish',
            icon: Icons.logout_rounded,
            onPressed: () async {
              await ref.read(authControllerProvider.notifier).signOut();
              if (context.mounted) {
                context.go(RoutePaths.auth);
              }
            },
          ),
        ],
      ),
    );
  }
}

class _ProfileMenuItem extends StatelessWidget {
  const _ProfileMenuItem({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Row(
        children: [
          Icon(icon, color: Theme.of(context).colorScheme.primary),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: Theme.of(context).textTheme.titleSmall),
                Text(subtitle, style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
          ),
          const Icon(Icons.chevron_right_rounded),
        ],
      ),
    );
  }
}
