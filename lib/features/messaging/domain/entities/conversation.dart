import 'message.dart';

final class Conversation {
  const Conversation({
    required this.id,
    required this.title,
    this.jobTitle = '',
    this.lastMessagePreview = '',
    this.unreadCount = 0,
    this.updatedAt = '',
    this.isArchived = false,
    this.messages = const [],
  });

  final String id;
  final String title;
  final String jobTitle;
  final String lastMessagePreview;
  final int unreadCount;
  final String updatedAt;
  final bool isArchived;
  final List<Message> messages;
}
