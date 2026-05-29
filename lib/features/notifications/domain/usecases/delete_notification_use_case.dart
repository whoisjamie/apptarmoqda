import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/notifications_repository_impl.dart';
import '../repositories/notifications_repository.dart';

final deleteNotificationUseCaseProvider = Provider<DeleteNotificationUseCase>((
  ref,
) {
  return DeleteNotificationUseCase(ref.watch(notificationsRepositoryProvider));
});

final class DeleteNotificationUseCase {
  const DeleteNotificationUseCase(this._repository);

  final NotificationsRepository _repository;

  Future<void> call(String id) {
    return _repository.deleteOne(id);
  }
}
