import '../../../notifications/domain/entities/app_notification.dart';
import 'conversation.dart';

final class MessagingPollResult {
  const MessagingPollResult({
    this.conversations = const [],
    this.notifications = const [],
  });

  final List<Conversation> conversations;
  final List<AppNotification> notifications;
}
