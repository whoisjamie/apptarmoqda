import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/notifications_repository_impl.dart';
import '../entities/app_notification.dart';
import '../repositories/notifications_repository.dart';

final getNotificationsUseCaseProvider = Provider<GetNotificationsUseCase>((
  ref,
) {
  return GetNotificationsUseCase(ref.watch(notificationsRepositoryProvider));
});

final class GetNotificationsUseCase {
  const GetNotificationsUseCase(this._repository);

  final NotificationsRepository _repository;

  Future<({List<AppNotification> notifications, int total})> call({
    bool unreadOnly = false,
    int page = 1,
    int limit = 50,
  }) {
    return _repository.getNotifications(
      unreadOnly: unreadOnly,
      page: page,
      limit: limit,
    );
  }
}
