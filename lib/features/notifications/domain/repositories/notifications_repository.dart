import '../entities/app_notification.dart';

abstract interface class NotificationsRepository {
  Future<({List<AppNotification> notifications, int total})> getNotifications({
    bool unreadOnly = false,
    int page = 1,
    int limit = 50,
  });

  Future<void> markRead(List<String> ids);

  Future<void> deleteOne(String id);

  Future<void> deleteMultiple(List<String> ids);
}
