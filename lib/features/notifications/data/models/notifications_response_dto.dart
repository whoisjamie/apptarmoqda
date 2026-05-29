import '../../domain/entities/app_notification.dart';
import 'notification_dto.dart';

final class NotificationsResponseDto {
  const NotificationsResponseDto({
    required this.notifications,
    required this.total,
  });

  final List<NotificationDto> notifications;
  final int total;

  factory NotificationsResponseDto.fromJson(Map<String, dynamic> json) {
    final items = json['notifications'];
    final notifications = items is List
        ? items.map(NotificationDto.fromJson).toList()
        : const <NotificationDto>[];
    return NotificationsResponseDto(
      notifications: notifications,
      total: _int(json['total'], fallback: notifications.length),
    );
  }

  List<AppNotification> toDomainList() {
    return notifications.map((item) => item.toDomain()).toList();
  }

  static int _int(Object? value, {int fallback = 0}) {
    if (value is int) return value;
    if (value is num) return value.round();
    return int.tryParse(value?.toString() ?? '') ?? fallback;
  }
}
