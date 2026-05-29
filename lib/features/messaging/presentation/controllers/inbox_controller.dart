import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/api/api_exception.dart';
import '../../domain/entities/conversation.dart';
import '../../domain/usecases/get_conversations_use_case.dart';
import '../../domain/usecases/poll_messaging_use_case.dart';
import 'inbox_state.dart';

final inboxControllerProvider =
    StateNotifierProvider<InboxController, InboxState>((ref) {
      return InboxController(
        getConversationsUseCase: ref.watch(getConversationsUseCaseProvider),
        pollMessagingUseCase: ref.watch(pollMessagingUseCaseProvider),
      );
    });

final class InboxController extends StateNotifier<InboxState> {
  InboxController({
    required GetConversationsUseCase getConversationsUseCase,
    required PollMessagingUseCase pollMessagingUseCase,
  }) : _getConversationsUseCase = getConversationsUseCase,
       _pollMessagingUseCase = pollMessagingUseCase,
       super(const InboxState());

  final GetConversationsUseCase _getConversationsUseCase;
  final PollMessagingUseCase _pollMessagingUseCase;

  Future<void> load() async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final conversations = await _getConversationsUseCase();
      state = state.copyWith(
        isLoading: false,
        conversations: conversations,
        lastPollTimestamp: DateTime.now().millisecondsSinceEpoch,
      );
    } catch (error) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: _messageFor(error),
      );
    }
  }

  Future<void> pollNow() async {
    state = state.copyWith(isRefreshing: true, clearError: true);
    try {
      final since = state.lastPollTimestamp ?? 0;
      final result = await _pollMessagingUseCase(since: since);
      state = state.copyWith(
        isRefreshing: false,
        conversations: _mergeConversations(
          state.conversations,
          result.conversations,
        ),
        lastPollTimestamp: DateTime.now().millisecondsSinceEpoch,
      );
    } catch (error) {
      state = state.copyWith(
        isRefreshing: false,
        errorMessage: _messageFor(error),
      );
    }
  }

  void removeConversation(String conversationId) {
    state = state.copyWith(
      conversations: state.conversations
          .where((conversation) => conversation.id != conversationId)
          .toList(),
    );
  }

  List<Conversation> _mergeConversations(
    List<Conversation> current,
    List<Conversation> incoming,
  ) {
    if (incoming.isEmpty) return current;
    final merged = <String, Conversation>{
      for (final conversation in current) conversation.id: conversation,
    };
    for (final conversation in incoming) {
      merged[conversation.id] = conversation;
    }
    return merged.values.toList();
  }

  String _messageFor(Object error) {
    if (error is ApiException) {
      if (error.statusCode == 401) {
        return 'Xabarlarni ko‘rish uchun tizimga kiring.';
      }
      if (error.statusCode != null && error.statusCode! >= 500) {
        return 'Serverda vaqtinchalik muammo bor. Keyinroq urinib ko‘ring.';
      }
      return error.message;
    }
    return 'Xabarlarni yuklab bo‘lmadi. Internet aloqasini tekshiring.';
  }
}
