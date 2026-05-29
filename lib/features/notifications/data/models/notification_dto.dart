import '../../domain/entities/app_notification.dart';

final class NotificationDto {
  const NotificationDto({
    required this.id,
    required this.type,
    required this.title,
    required this.body,
    required this.isRead,
    required this.createdAt,
  });

  final String id;
  final String type;
  final String title;
  final String body;
  final bool isRead;
  final String createdAt;

  factory NotificationDto.fromJson(Object? json) {
    final map = json is Map<String, dynamic> ? json : const <String, dynamic>{};
    return NotificationDto(
      id: _string(map['_id'] ?? map['id']),
      type: _string(map['type'], fallback: 'general'),
      title: _string(map['title'], fallback: 'Bildirishnoma'),
      body: _string(map['body'] ?? map['message']),
      isRead: _read(map['read'] ?? map['isRead']),
      createdAt: _string(map['createdAt']),
    );
  }

  AppNotification toDomain() {
    return AppNotification(
      id: id,
      type: type,
      title: title,
      body: body,
      isRead: isRead,
      createdAt: createdAt,
    );
  }

  static bool _read(Object? value) {
    if (value is bool) return value;
    if (value is num) return value > 0;
    final text = value?.toString().toLowerCase();
    return text == 'true' || text == '1' || text == 'read';
  }

  static String _string(Object? value, {String fallback = ''}) {
    final text = value?.toString().trim();
    return text == null || text.isEmpty ? fallback : text;
  }
}
