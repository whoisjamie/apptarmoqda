import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/notifications_repository_impl.dart';
import '../repositories/notifications_repository.dart';

final markNotificationsReadUseCaseProvider =
    Provider<MarkNotificationsReadUseCase>((ref) {
      return MarkNotificationsReadUseCase(
        ref.watch(notificationsRepositoryProvider),
      );
    });

final class MarkNotificationsReadUseCase {
  const MarkNotificationsReadUseCase(this._repository);

  final NotificationsRepository _repository;

  Future<void> call(List<String> ids) {
    return _repository.markRead(ids);
  }
}
