import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/messaging_repository_impl.dart';
import '../repositories/messaging_repository.dart';

final markConversationReadUseCaseProvider =
    Provider<MarkConversationReadUseCase>((ref) {
      return MarkConversationReadUseCase(
        ref.watch(messagingRepositoryProvider),
      );
    });

final class MarkConversationReadUseCase {
  const MarkConversationReadUseCase(this._repository);

  final MessagingRepository _repository;

  Future<void> call(String conversationId) {
    return _repository.markConversationRead(conversationId);
  }
}
