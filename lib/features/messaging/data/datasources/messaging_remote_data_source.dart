import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/api/api_client.dart';
import '../../../../core/api/api_endpoints.dart';
import '../../../../core/api/dio_provider.dart';
import '../models/conversation_dto.dart';
import '../models/message_dto.dart';
import '../models/messaging_poll_response_dto.dart';
import '../models/send_message_request_dto.dart';

final messagingRemoteDataSourceProvider = Provider<MessagingRemoteDataSource>((
  ref,
) {
  return MessagingRemoteDataSource(ref.watch(apiClientProvider));
});

final class MessagingRemoteDataSource {
  const MessagingRemoteDataSource(this._apiClient);

  final ApiClient _apiClient;

  Future<List<ConversationDto>> getConversations() async {
    final data = await _apiClient.get<Map<String, dynamic>>(
      ApiEndpoints.messaging.list,
      decoder: _mapOrEmpty,
    );
    final items = data?['conversations'];
    return items is List
        ? items.map(ConversationDto.fromJson).toList()
        : const [];
  }

  Future<MessagingPollResponseDto> pollMessaging({required int since}) async {
    final data = await _apiClient.get<Map<String, dynamic>>(
      ApiEndpoints.messaging.polling,
      queryParameters: {'since': since},
      decoder: _mapOrEmpty,
    );
    return MessagingPollResponseDto.fromJson(data ?? const <String, dynamic>{});
  }

  Future<MessageDto> sendMessage({
    required String conversationId,
    required SendMessageRequestDto request,
  }) async {
    final data = await _apiClient.post<Map<String, dynamic>>(
      ApiEndpoints.messaging.send(conversationId),
      data: request.toJson(),
      decoder: _mapOrEmpty,
    );
    return MessageDto.fromJson(data?['message'] ?? data);
  }

  Future<void> markConversationRead(String conversationId) async {
    await _apiClient.put<Object?>(
      ApiEndpoints.messaging.markRead(conversationId),
    );
  }

  Future<void> archiveConversation(String conversationId) async {
    await _apiClient.put<Object?>(
      ApiEndpoints.messaging.archive(conversationId),
    );
  }

  static Map<String, dynamic> _mapOrEmpty(Object? json) {
    if (json is Map<String, dynamic>) return json;
    return const <String, dynamic>{};
  }
}
