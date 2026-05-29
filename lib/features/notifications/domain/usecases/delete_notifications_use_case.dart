import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/notifications_repository_impl.dart';
import '../repositories/notifications_repository.dart';

final deleteNotificationsUseCaseProvider = Provider<DeleteNotificationsUseCase>(
  (ref) {
    return DeleteNotificationsUseCase(
      ref.watch(notificationsRepositoryProvider),
    );
  },
);

final class DeleteNotificationsUseCase {
  const DeleteNotificationsUseCase(this._repository);

  final NotificationsRepository _repository;

  Future<void> call(List<String> ids) {
    return _repository.deleteMultiple(ids);
  }
}
