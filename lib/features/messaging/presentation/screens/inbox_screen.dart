import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/localization/app_localizations.dart';
import '../../../../app/router/route_names.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../auth/presentation/controllers/auth_controller.dart';
import '../../../auth/presentation/controllers/auth_state.dart';
import '../controllers/inbox_controller.dart';
import '../widgets/conversation_list_item.dart';

class InboxScreen extends ConsumerStatefulWidget {
  const InboxScreen({super.key});

  @override
  ConsumerState<InboxScreen> createState() => _InboxScreenState();
}

class _InboxScreenState extends ConsumerState<InboxScreen> {
  bool _loaded = false;

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authControllerProvider);
    final state = ref.watch(inboxControllerProvider);

    if (authState.status == AuthStatus.unknown) {
      return const TarmoqdaScaffold(
        showAppBar: false,
        body: AppLoadingView(message: 'Sessiya tekshirilmoqda...'),
      );
    }

    if (!authState.isAuthenticated) {
      _loaded = false;
      return TarmoqdaScaffold(
        showAppBar: false,
        body: ListView(
          children: [
            const ScreenHeader(
              title: 'Xabarlar',
              subtitle: 'Ish beruvchilar bilan yozishmalar',
            ),
            const SizedBox(height: AppSpacing.sectionGap),
            const AppEmptyState(
              icon: Icons.lock_outline_rounded,
              title: 'Tizimga kiring',
              message: 'Xabarlarni ko‘rish uchun tizimga kiring.',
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
      Future.microtask(() => ref.read(inboxControllerProvider.notifier).load());
    }

    return TarmoqdaScaffold(
      showAppBar: false,
      body: RefreshIndicator(
        onRefresh: () => ref.read(inboxControllerProvider.notifier).load(),
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          children: [
            Row(
              children: [
                Expanded(
                  child: ScreenHeader(
                    title: 'Xabarlar',
                    subtitle: state.unreadCount > 0
                        ? '${state.unreadCount} ta o‘qilmagan xabar'
                        : 'Ish beruvchilar bilan yozishmalar',
                  ),
                ),
                IconButton.filledTonal(
                  tooltip: context.tr('Bildirishnomalar'),
                  onPressed: () => context.push(RoutePaths.notifications),
                  icon: const Icon(Icons.notifications_none_rounded),
                ),
                const SizedBox(width: AppSpacing.xs),
                IconButton.filledTonal(
                  tooltip: context.tr('Yangilash'),
                  onPressed: state.isRefreshing
                      ? null
                      : () => ref
                            .read(inboxControllerProvider.notifier)
                            .pollNow(),
                  icon: state.isRefreshing
                      ? const SizedBox.square(
                          dimension: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.sync_rounded),
                ),
              ],
            ),
            if (state.errorMessage != null) ...[
              const SizedBox(height: AppSpacing.md),
              AppWarningBanner(
                title: 'Xabarlarni yangilab bo‘lmadi',
                message: state.errorMessage!,
              ),
            ],
            const SizedBox(height: AppSpacing.lg),
            if (state.isLoading)
              const TileListSkeleton()
            else if (state.errorMessage != null && state.conversations.isEmpty)
              AppErrorView(
                message: state.errorMessage!,
                onRetry: () =>
                    ref.read(inboxControllerProvider.notifier).load(),
              )
            else if (state.conversations.isEmpty)
              AppEmptyState(
                title: 'Hali xabarlar yo‘q',
                message: 'Ish beruvchilar bilan suhbatlar shu yerda ko‘rinadi.',
                icon: Icons.chat_bubble_outline_rounded,
                actionLabel: 'Ish qidirish',
                onAction: () => context.go(RoutePaths.search),
              )
            else
              ...state.conversations.map(
                (conversation) => Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.md),
                  child: ConversationListItem(
                    conversation: conversation,
                    onTap: () =>
                        context.push(RoutePaths.conversation(conversation.id)),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
