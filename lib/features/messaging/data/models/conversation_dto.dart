import '../../domain/entities/conversation.dart';
import 'message_dto.dart';

final class ConversationDto {
  const ConversationDto({
    required this.id,
    required this.title,
    required this.jobTitle,
    required this.lastMessagePreview,
    required this.unreadCount,
    required this.updatedAt,
    required this.isArchived,
    required this.messages,
  });

  final String id;
  final String title;
  final String jobTitle;
  final String lastMessagePreview;
  final int unreadCount;
  final String updatedAt;
  final bool isArchived;
  final List<MessageDto> messages;

  factory ConversationDto.fromJson(Object? json) {
    final map = json is Map<String, dynamic> ? json : const <String, dynamic>{};
    final lastMessage = MessageDto.fromJson(map['lastMessage']);
    final messages = _messages(map['messages']);
    return ConversationDto(
      id: _string(map['_id'] ?? map['id']),
      title: _title(map),
      jobTitle: _string(
        map['jobTitle'] ?? map['postTitle'] ?? map['vacancyTitle'],
      ),
      lastMessagePreview: lastMessage.text,
      unreadCount: _unreadCount(map['unread']),
      updatedAt: _string(map['updatedAt'] ?? map['lastMessageAt']),
      isArchived: map['archived'] == true || map['isArchived'] == true,
      messages: messages.isEmpty && lastMessage.text.isNotEmpty
          ? [lastMessage]
          : messages,
    );
  }

  Conversation toDomain() {
    return Conversation(
      id: id,
      title: title,
      jobTitle: jobTitle,
      lastMessagePreview: lastMessagePreview,
      unreadCount: unreadCount,
      updatedAt: updatedAt,
      isArchived: isArchived,
      messages: messages.map((message) => message.toDomain()).toList(),
    );
  }

  static List<MessageDto> _messages(Object? value) {
    return value is List ? value.map(MessageDto.fromJson).toList() : const [];
  }

  static int _unreadCount(Object? value) {
    if (value is bool) return value ? 1 : 0;
    if (value is int) return value;
    if (value is num) return value.round();
    if (value is List) return value.length;
    return int.tryParse(value?.toString() ?? '') ?? 0;
  }

  static String _title(Map<String, dynamic> map) {
    final direct = _string(map['title'] ?? map['name'] ?? map['companyName']);
    if (direct.isNotEmpty) return direct;
    final participants = map['participants'];
    if (participants is List && participants.isNotEmpty) {
      final first = participants.first;
      if (first is String) return first;
      if (first is Map<String, dynamic>) {
        return _string(first['name'] ?? first['username'], fallback: 'Suhbat');
      }
    }
    return 'Suhbat';
  }

  static String _string(Object? value, {String fallback = ''}) {
    final text = value?.toString().trim();
    return text == null || text.isEmpty ? fallback : text;
  }
}
