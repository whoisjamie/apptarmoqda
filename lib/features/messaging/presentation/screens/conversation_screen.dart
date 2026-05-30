import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/localization/app_localizations.dart';
import '../../../../app/router/route_names.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/widgets.dart';
import '../../../auth/presentation/controllers/auth_controller.dart';
import '../../../auth/presentation/controllers/auth_state.dart';
import '../../../reports/domain/entities/report_target_type.dart';
import '../../../reports/presentation/widgets/report_bottom_sheet.dart';
import '../controllers/conversation_controller.dart';
import '../controllers/inbox_controller.dart';
import '../widgets/archive_conversation_sheet.dart';
import '../widgets/message_bubble.dart';
import '../widgets/message_input_bar.dart';

class ConversationScreen extends ConsumerStatefulWidget {
  const ConversationScreen({required this.conversationId, super.key});

  final String conversationId;

  @override
  ConsumerState<ConversationScreen> createState() => _ConversationScreenState();
}

class _ConversationScreenState extends ConsumerState<ConversationScreen> {
  bool _loaded = false;

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authControllerProvider);
    final state = ref.watch(
      conversationControllerProvider(widget.conversationId),
    );
    final conversation = state.conversation;

    if (authState.status == AuthStatus.unknown) {
      return const TarmoqdaScaffold(
        title: 'Suhbat',
        body: AppLoadingView(message: 'Sessiya tekshirilmoqda...'),
      );
    }

    if (!authState.isAuthenticated) {
      _loaded = false;
      return TarmoqdaScaffold(
        title: 'Suhbat',
        body: ListView(
          padding: const EdgeInsets.all(AppSpacing.screenHorizontal),
          children: [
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
      Future.microtask(
        () => ref
            .read(
              conversationControllerProvider(widget.conversationId).notifier,
            )
            .load(),
      );
    }

    return TarmoqdaScaffold(
      title: conversation?.title ?? 'Suhbat',
      localizeTitle: conversation == null,
      actions: [
        IconButton(
          tooltip: context.tr('Arxivlash'),
          onPressed: conversation == null
              ? null
              : () => _showArchiveSheet(context, state.isArchiving),
          icon: const Icon(Icons.archive_outlined),
        ),
        IconButton(
          tooltip: context.tr('Shikoyat qilish'),
          onPressed: conversation == null
              ? null
              : () => _showReportSheet(context, widget.conversationId),
          icon: const Icon(Icons.flag_outlined),
        ),
      ],
      padding: EdgeInsets.zero,
      bottomNavigationBar: MessageInputBar(
        isSending: state.isSending,
        onSend: (text) async {
          final sent = await ref
              .read(
                conversationControllerProvider(widget.conversationId).notifier,
              )
              .send(text);
          if (context.mounted && sent) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(context.tr('Xabar yuborildi.'))),
            );
          }
          return sent;
        },
      ),
      body: state.isLoading
          ? const AppLoadingView(message: 'Suhbat yuklanmoqda...')
          : state.errorMessage != null && conversation == null
          ? AppErrorView(
              message: state.errorMessage!,
              onRetry: () => ref
                  .read(
                    conversationControllerProvider(
                      widget.conversationId,
                    ).notifier,
                  )
                  .load(),
            )
          : ListView(
              padding: const EdgeInsets.all(AppSpacing.screenHorizontal),
              children: [
                if (conversation?.jobTitle.isNotEmpty ?? false) ...[
                  AppInfoBanner(
                    title: 'Vakansiya',
                    message: conversation!.jobTitle,
                    localizeMessage: false,
                  ),
                  const SizedBox(height: AppSpacing.md),
                ],
                if (state.errorMessage != null) ...[
                  AppWarningBanner(
                    title: 'Suhbat xatosi',
                    message: state.errorMessage!,
                  ),
                  const SizedBox(height: AppSpacing.md),
                ],
                const AppInfoBanner(
                  title: 'Suhbat tarixi',
                  message:
                      'To‘liq suhbat tarixi API orqali qaytmasa, oxirgi xabar ko‘rsatiladi.',
                ),
                const SizedBox(height: AppSpacing.lg),
                if (conversation == null || conversation.messages.isEmpty)
                  const AppEmptyState(
                    title: 'Xabar yo‘q',
                    message: 'Bu suhbatda ko‘rsatiladigan xabar topilmadi.',
                    icon: Icons.chat_bubble_outline_rounded,
                  )
                else
                  ...conversation.messages.map(
                    (message) => MessageBubble(message: message),
                  ),
              ],
            ),
    );
  }

  void _showArchiveSheet(BuildContext context, bool isArchiving) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: false,
      builder: (sheetContext) {
        return ArchiveConversationSheet(
          isLoading: isArchiving,
          onArchive: () async {
            final archived = await ref
                .read(
                  conversationControllerProvider(
                    widget.conversationId,
                  ).notifier,
                )
                .archive();
            if (!context.mounted || !archived) return;
            Navigator.of(sheetContext).pop();
            ref
                .read(inboxControllerProvider.notifier)
                .removeConversation(widget.conversationId);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(context.tr('Suhbat arxivlandi.'))),
            );
            context.go(RoutePaths.inbox);
          },
        );
      },
    );
  }

  Future<void> _showReportSheet(BuildContext context, String targetId) async {
    final submitted = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: ReportBottomSheet(
          targetId: targetId,
          targetType: ReportTargetType.conversation,
        ),
      ),
    );
    if (!context.mounted || submitted != true) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          context.tr('Hisobot yuborildi. TARMOQDA jamoasi ko‘rib chiqadi.'),
        ),
      ),
    );
  }
}
