import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/api/api_exception.dart';
import '../../domain/entities/app_notification.dart';
import '../../domain/usecases/delete_notification_use_case.dart';
import '../../domain/usecases/delete_notifications_use_case.dart';
import '../../domain/usecases/get_notifications_use_case.dart';
import '../../domain/usecases/mark_notifications_read_use_case.dart';
import 'notifications_state.dart';

final notificationsControllerProvider =
    StateNotifierProvider<NotificationsController, NotificationsState>((ref) {
      return NotificationsController(
        getNotificationsUseCase: ref.watch(getNotificationsUseCaseProvider),
        markNotificationsReadUseCase: ref.watch(
          markNotificationsReadUseCaseProvider,
        ),
        deleteNotificationUseCase: ref.watch(deleteNotificationUseCaseProvider),
        deleteNotificationsUseCase: ref.watch(
          deleteNotificationsUseCaseProvider,
        ),
      );
    });

final class NotificationsController extends StateNotifier<NotificationsState> {
  NotificationsController({
    required GetNotificationsUseCase getNotificationsUseCase,
    required MarkNotificationsReadUseCase markNotificationsReadUseCase,
    required DeleteNotificationUseCase deleteNotificationUseCase,
    required DeleteNotificationsUseCase deleteNotificationsUseCase,
  }) : _getNotificationsUseCase = getNotificationsUseCase,
       _markNotificationsReadUseCase = markNotificationsReadUseCase,
       _deleteNotificationUseCase = deleteNotificationUseCase,
       _deleteNotificationsUseCase = deleteNotificationsUseCase,
       super(const NotificationsState());

  final GetNotificationsUseCase _getNotificationsUseCase;
  final MarkNotificationsReadUseCase _markNotificationsReadUseCase;
  final DeleteNotificationUseCase _deleteNotificationUseCase;
  final DeleteNotificationsUseCase _deleteNotificationsUseCase;

  Future<void> load({bool? unreadOnly}) async {
    final filter = unreadOnly ?? state.unreadOnly;
    state = state.copyWith(
      isLoading: true,
      unreadOnly: filter,
      clearError: true,
    );
    try {
      final result = await _getNotificationsUseCase(unreadOnly: filter);
      state = state.copyWith(
        isLoading: false,
        notifications: result.notifications,
        total: result.total,
      );
    } catch (error) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: _messageFor(error),
      );
    }
  }

  Future<void> setUnreadOnly(bool unreadOnly) {
    return load(unreadOnly: unreadOnly);
  }

  Future<bool> markRead(String id) async {
    state = state.copyWith(isMutating: true, clearError: true);
    try {
      await _markNotificationsReadUseCase([id]);
      state = state.copyWith(
        isMutating: false,
        notifications: state.notifications.map((notification) {
          if (notification.id != id) return notification;
          return _copyNotification(notification, isRead: true);
        }).toList(),
      );
      return true;
    } catch (error) {
      state = state.copyWith(
        isMutating: false,
        errorMessage: _messageFor(error),
      );
      return false;
    }
  }

  Future<bool> markAllRead() async {
    final ids = state.notifications
        .where(
          (notification) => !notification.isRead && notification.id.isNotEmpty,
        )
        .map((notification) => notification.id)
        .toList();
    if (ids.isEmpty) return true;
    state = state.copyWith(isMutating: true, clearError: true);
    try {
      await _markNotificationsReadUseCase(ids);
      state = state.copyWith(
        isMutating: false,
        notifications: [
          for (final notification in state.notifications)
            _copyNotification(notification, isRead: true),
        ],
      );
      return true;
    } catch (error) {
      state = state.copyWith(
        isMutating: false,
        errorMessage: _messageFor(error),
      );
      return false;
    }
  }

  Future<bool> deleteOne(String id) async {
    state = state.copyWith(isMutating: true, clearError: true);
    try {
      await _deleteNotificationUseCase(id);
      state = state.copyWith(
        isMutating: false,
        notifications: state.notifications
            .where((notification) => notification.id != id)
            .toList(),
        total: state.total > 0 ? state.total - 1 : 0,
      );
      return true;
    } catch (error) {
      state = state.copyWith(
        isMutating: false,
        errorMessage: _messageFor(error),
      );
      return false;
    }
  }

  Future<bool> deleteReadNotifications() async {
    final ids = state.notifications
        .where(
          (notification) => notification.isRead && notification.id.isNotEmpty,
        )
        .map((notification) => notification.id)
        .toList();
    if (ids.isEmpty) return true;
    state = state.copyWith(isMutating: true, clearError: true);
    try {
      await _deleteNotificationsUseCase(ids);
      state = state.copyWith(
        isMutating: false,
        notifications: state.notifications
            .where((notification) => !ids.contains(notification.id))
            .toList(),
        total: state.total - ids.length < 0 ? 0 : state.total - ids.length,
      );
      return true;
    } catch (error) {
      state = state.copyWith(
        isMutating: false,
        errorMessage: _messageFor(error),
      );
      return false;
    }
  }

  AppNotification _copyNotification(
    AppNotification notification, {
    required bool isRead,
  }) {
    return AppNotification(
      id: notification.id,
      type: notification.type,
      title: notification.title,
      body: notification.body,
      isRead: isRead,
      createdAt: notification.createdAt,
    );
  }

  String _messageFor(Object error) {
    if (error is ApiException) {
      if (error.statusCode == 401) {
        return 'Bildirishnomalarni ko‘rish uchun tizimga kiring.';
      }
      if (error.statusCode != null && error.statusCode! >= 500) {
        return 'Serverda vaqtinchalik muammo bor. Keyinroq urinib ko‘ring.';
      }
      return error.message;
    }
    return 'Bildirishnomalarni yuklab bo‘lmadi. Internet aloqasini tekshiring.';
  }
}
