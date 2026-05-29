import '../../domain/entities/app_notification.dart';

final class NotificationsState {
  const NotificationsState({
    this.isLoading = false,
    this.isMutating = false,
    this.errorMessage,
    this.notifications = const [],
    this.total = 0,
    this.unreadOnly = false,
  });

  final bool isLoading;
  final bool isMutating;
  final String? errorMessage;
  final List<AppNotification> notifications;
  final int total;
  final bool unreadOnly;

  int get unreadCount {
    return notifications.where((notification) => !notification.isRead).length;
  }

  NotificationsState copyWith({
    bool? isLoading,
    bool? isMutating,
    String? errorMessage,
    bool clearError = false,
    List<AppNotification>? notifications,
    int? total,
    bool? unreadOnly,
  }) {
    return NotificationsState(
      isLoading: isLoading ?? this.isLoading,
      isMutating: isMutating ?? this.isMutating,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
      notifications: notifications ?? this.notifications,
      total: total ?? this.total,
      unreadOnly: unreadOnly ?? this.unreadOnly,
    );
  }
}
