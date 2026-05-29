import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/api/api_exception.dart';
import '../../domain/entities/conversation.dart';
import '../../domain/entities/message.dart';
import '../../domain/usecases/archive_conversation_use_case.dart';
import '../../domain/usecases/get_conversations_use_case.dart';
import '../../domain/usecases/mark_conversation_read_use_case.dart';
import '../../domain/usecases/send_message_use_case.dart';
import 'conversation_state.dart';

final conversationControllerProvider = StateNotifierProvider.autoDispose
    .family<ConversationController, ConversationState, String>((ref, id) {
      return ConversationController(
        conversationId: id,
        getConversationsUseCase: ref.watch(getConversationsUseCaseProvider),
        markConversationReadUseCase: ref.watch(
          markConversationReadUseCaseProvider,
        ),
        sendMessageUseCase: ref.watch(sendMessageUseCaseProvider),
        archiveConversationUseCase: ref.watch(
          archiveConversationUseCaseProvider,
        ),
      );
    });

final class ConversationController extends StateNotifier<ConversationState> {
  ConversationController({
    required String conversationId,
    required GetConversationsUseCase getConversationsUseCase,
    required MarkConversationReadUseCase markConversationReadUseCase,
    required SendMessageUseCase sendMessageUseCase,
    required ArchiveConversationUseCase archiveConversationUseCase,
  }) : _conversationId = conversationId,
       _getConversationsUseCase = getConversationsUseCase,
       _markConversationReadUseCase = markConversationReadUseCase,
       _sendMessageUseCase = sendMessageUseCase,
       _archiveConversationUseCase = archiveConversationUseCase,
       super(const ConversationState());

  final String _conversationId;
  final GetConversationsUseCase _getConversationsUseCase;
  final MarkConversationReadUseCase _markConversationReadUseCase;
  final SendMessageUseCase _sendMessageUseCase;
  final ArchiveConversationUseCase _archiveConversationUseCase;

  Future<void> load() async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final conversations = await _getConversationsUseCase();
      final conversation = conversations.firstWhere(
        (item) => item.id == _conversationId,
        orElse: () => Conversation(id: _conversationId, title: 'Suhbat'),
      );
      state = state.copyWith(isLoading: false, conversation: conversation);
      await _markConversationReadUseCase(_conversationId);
      state = state.copyWith(
        conversation: Conversation(
          id: conversation.id,
          title: conversation.title,
          jobTitle: conversation.jobTitle,
          lastMessagePreview: conversation.lastMessagePreview,
          unreadCount: 0,
          updatedAt: conversation.updatedAt,
          isArchived: conversation.isArchived,
          messages: conversation.messages,
        ),
      );
    } catch (error) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: _messageFor(error),
      );
    }
  }

  Future<bool> send(String text) async {
    final trimmed = text.trim();
    if (trimmed.isEmpty) {
      state = state.copyWith(errorMessage: 'Xabar matnini kiriting.');
      return false;
    }
    state = state.copyWith(isSending: true, clearError: true);
    try {
      final message = await _sendMessageUseCase(
        conversationId: _conversationId,
        text: trimmed,
      );
      final current = state.conversation;
      if (current != null) {
        state = state.copyWith(
          conversation: _appendMessage(current, message),
          isSending: false,
        );
      } else {
        state = state.copyWith(isSending: false);
      }
      return true;
    } catch (error) {
      state = state.copyWith(
        isSending: false,
        errorMessage: _messageFor(error),
      );
      return false;
    }
  }

  Future<bool> archive() async {
    state = state.copyWith(isArchiving: true, clearError: true);
    try {
      await _archiveConversationUseCase(_conversationId);
      state = state.copyWith(isArchiving: false);
      return true;
    } catch (error) {
      state = state.copyWith(
        isArchiving: false,
        errorMessage: _messageFor(error),
      );
      return false;
    }
  }

  Conversation _appendMessage(Conversation conversation, Message message) {
    return Conversation(
      id: conversation.id,
      title: conversation.title,
      jobTitle: conversation.jobTitle,
      lastMessagePreview: message.text,
      unreadCount: conversation.unreadCount,
      updatedAt: message.createdAt,
      isArchived: conversation.isArchived,
      messages: [...conversation.messages, message],
    );
  }

  String _messageFor(Object error) {
    if (error is ApiException) {
      if (error.statusCode == 401) {
        return 'Xabar yuborish uchun tizimga kiring.';
      }
      if (error.statusCode != null && error.statusCode! >= 500) {
        return 'Serverda vaqtinchalik muammo bor. Keyinroq urinib ko‘ring.';
      }
      return error.message;
    }
    return 'So‘rov bajarilmadi. Internet aloqasini tekshiring.';
  }
}
