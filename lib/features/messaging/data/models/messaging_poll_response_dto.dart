import '../../../notifications/data/models/notification_dto.dart';
import '../../domain/entities/messaging_poll_result.dart';
import 'conversation_dto.dart';

final class MessagingPollResponseDto {
  const MessagingPollResponseDto({
    required this.conversations,
    required this.notifications,
  });

  final List<ConversationDto> conversations;
  final List<NotificationDto> notifications;

  factory MessagingPollResponseDto.fromJson(Map<String, dynamic> json) {
    final conversations = json['conversations'];
    final notifications = json['notifications'];
    return MessagingPollResponseDto(
      conversations: conversations is List
          ? conversations.map(ConversationDto.fromJson).toList()
          : const [],
      notifications: notifications is List
          ? notifications.map(NotificationDto.fromJson).toList()
          : const [],
    );
  }

  MessagingPollResult toDomain() {
    return MessagingPollResult(
      conversations: conversations.map((item) => item.toDomain()).toList(),
      notifications: notifications.map((item) => item.toDomain()).toList(),
    );
  }
}
