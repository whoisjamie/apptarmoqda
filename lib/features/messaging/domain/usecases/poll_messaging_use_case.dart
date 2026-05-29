import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/messaging_repository_impl.dart';
import '../entities/messaging_poll_result.dart';
import '../repositories/messaging_repository.dart';

final pollMessagingUseCaseProvider = Provider<PollMessagingUseCase>((ref) {
  return PollMessagingUseCase(ref.watch(messagingRepositoryProvider));
});

final class PollMessagingUseCase {
  const PollMessagingUseCase(this._repository);

  final MessagingRepository _repository;

  Future<MessagingPollResult> call({required int since}) {
    return _repository.pollMessaging(since: since);
  }
}
