import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/app_notification.dart';
import '../../domain/repositories/notifications_repository.dart';
import '../datasources/notifications_remote_data_source.dart';

final notificationsRepositoryProvider = Provider<NotificationsRepository>((
  ref,
) {
  return NotificationsRepositoryImpl(
    ref.watch(notificationsRemoteDataSourceProvider),
  );
});

final class NotificationsRepositoryImpl implements NotificationsRepository {
  const NotificationsRepositoryImpl(this._remoteDataSource);

  final NotificationsRemoteDataSource _remoteDataSource;

  @override
  Future<({List<AppNotification> notifications, int total})> getNotifications({
    bool unreadOnly = false,
    int page = 1,
    int limit = 50,
  }) async {
    final response = await _remoteDataSource.getNotifications(
      unreadOnly: unreadOnly,
      page: page,
      limit: limit,
    );
    return (notifications: response.toDomainList(), total: response.total);
  }

  @override
  Future<void> markRead(List<String> ids) => _remoteDataSource.markRead(ids);

  @override
  Future<void> deleteOne(String id) => _remoteDataSource.deleteOne(id);

  @override
  Future<void> deleteMultiple(List<String> ids) {
    return _remoteDataSource.deleteMultiple(ids);
  }
}
