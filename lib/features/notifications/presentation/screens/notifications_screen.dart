import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/localization/app_localizations.dart';
import '../../../../app/router/route_names.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../auth/presentation/controllers/auth_controller.dart';
import '../../../auth/presentation/controllers/auth_state.dart';
import '../controllers/notifications_controller.dart';
import '../widgets/notification_card.dart';
import '../widgets/notification_filter_bar.dart';

class NotificationsScreen extends ConsumerStatefulWidget {
  const NotificationsScreen({super.key});

  @override
  ConsumerState<NotificationsScreen> createState() =>
      _NotificationsScreenState();
}

class _NotificationsScreenState extends ConsumerState<NotificationsScreen> {
  bool _loaded = false;

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authControllerProvider);
    final state = ref.watch(notificationsControllerProvider);

    if (authState.status == AuthStatus.unknown) {
      return const TarmoqdaScaffold(
        title: 'Bildirishnomalar',
        body: AppLoadingView(message: 'Sessiya tekshirilmoqda...'),
      );
    }

    if (!authState.isAuthenticated) {
      _loaded = false;
      return TarmoqdaScaffold(
        title: 'Bildirishnomalar',
        body: ListView(
          children: [
            const AppEmptyState(
              icon: Icons.lock_outline_rounded,
              title: 'Tizimga kiring',
              message: 'Bildirishnomalarni ko‘rish uchun tizimga kiring.',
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

    if (!_loaded) {
      _loaded = true;
      Future.microtask(
        () => ref.read(notificationsControllerProvider.notifier).load(),
      );
    }

    return TarmoqdaScaffold(
      title: 'Bildirishnomalar',
      actions: [
        if (state.unreadCount > 0)
          AppTextButton(
            label: 'O‘qildi',
            isLoading: state.isMutating,
            onPressed: () => ref
                .read(notificationsControllerProvider.notifier)
                .markAllRead(),
          ),
      ],
      body: RefreshIndicator(
        onRefresh: () =>
            ref.read(notificationsControllerProvider.notifier).load(),
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          children: [
            ScreenHeader(
              title: 'Bildirishnomalar',
              subtitle: state.total > 0
                  ? '${state.total} ta bildirishnoma'
                  : 'Muhim yangiliklar shu yerda ko‘rinadi',
            ),
            const SizedBox(height: AppSpacing.md),
            NotificationFilterBar(
              unreadOnly: state.unreadOnly,
              onChanged: (value) => ref
                  .read(notificationsControllerProvider.notifier)
                  .setUnreadOnly(value),
            ),
            if (state.errorMessage != null) ...[
              const SizedBox(height: AppSpacing.md),
              AppWarningBanner(
                title: 'Bildirishnoma xatosi',
                message: state.errorMessage!,
              ),
            ],
            if (state.notifications.any((notification) => notification.isRead))
              Align(
                alignment: Alignment.centerLeft,
                child: AppTextButton(
                  label: 'O‘qilganlarni o‘chirish',
                  icon: Icons.delete_sweep_outlined,
                  isLoading: state.isMutating,
                  onPressed: () => ref
                      .read(notificationsControllerProvider.notifier)
                      .deleteReadNotifications(),
                ),
              ),
            const SizedBox(height: AppSpacing.lg),
            if (state.isLoading)
              const AppLoadingView(message: 'Bildirishnomalar yuklanmoqda...')
            else if (state.errorMessage != null && state.notifications.isEmpty)
              AppErrorView(
                message: state.errorMessage!,
                onRetry: () =>
                    ref.read(notificationsControllerProvider.notifier).load(),
              )
            else if (state.notifications.isEmpty)
              const AppEmptyState(
                title: 'Bildirishnoma yo‘q',
                message: 'Yangi bildirishnomalar shu yerda ko‘rinadi.',
                icon: Icons.notifications_none_rounded,
              )
            else
              ...state.notifications.map(
                (notification) => Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.md),
                  child: NotificationCard(
                    notification: notification,
                    onTap: notification.isRead
                        ? () {}
                        : () => ref
                              .read(notificationsControllerProvider.notifier)
                              .markRead(notification.id),
                    onDelete: () async {
                      final deleted = await ref
                          .read(notificationsControllerProvider.notifier)
                          .deleteOne(notification.id);
                      if (!context.mounted || !deleted) return;
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            context.tr('Bildirishnoma o‘chirildi.'),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
