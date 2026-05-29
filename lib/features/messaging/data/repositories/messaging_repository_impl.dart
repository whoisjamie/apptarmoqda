import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/conversation.dart';
import '../../domain/entities/message.dart';
import '../../domain/entities/messaging_poll_result.dart';
import '../../domain/repositories/messaging_repository.dart';
import '../datasources/messaging_remote_data_source.dart';
import '../models/send_message_request_dto.dart';

final messagingRepositoryProvider = Provider<MessagingRepository>((ref) {
  return MessagingRepositoryImpl(ref.watch(messagingRemoteDataSourceProvider));
});

final class MessagingRepositoryImpl implements MessagingRepository {
  const MessagingRepositoryImpl(this._remoteDataSource);

  final MessagingRemoteDataSource _remoteDataSource;

  @override
  Future<List<Conversation>> getConversations() async {
    final conversations = await _remoteDataSource.getConversations();
    return conversations.map((item) => item.toDomain()).toList();
  }

  @override
  Future<MessagingPollResult> pollMessaging({required int since}) async {
    final response = await _remoteDataSource.pollMessaging(since: since);
    return response.toDomain();
  }

  @override
  Future<Message> sendMessage({
    required String conversationId,
    required String text,
  }) async {
    final message = await _remoteDataSource.sendMessage(
      conversationId: conversationId,
      request: SendMessageRequestDto(text: text),
    );
    return message.toDomain();
  }

  @override
  Future<void> markConversationRead(String conversationId) {
    return _remoteDataSource.markConversationRead(conversationId);
  }

  @override
  Future<void> archiveConversation(String conversationId) {
    return _remoteDataSource.archiveConversation(conversationId);
  }
}
