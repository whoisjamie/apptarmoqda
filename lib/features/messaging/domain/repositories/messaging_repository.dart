import '../entities/conversation.dart';
import '../entities/message.dart';
import '../entities/messaging_poll_result.dart';

abstract interface class MessagingRepository {
  Future<List<Conversation>> getConversations();

  Future<MessagingPollResult> pollMessaging({required int since});

  Future<Message> sendMessage({
    required String conversationId,
    required String text,
  });

  Future<void> markConversationRead(String conversationId);

  Future<void> archiveConversation(String conversationId);
}
