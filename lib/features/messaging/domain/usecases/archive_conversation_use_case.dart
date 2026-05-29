import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/messaging_repository_impl.dart';
import '../repositories/messaging_repository.dart';

final archiveConversationUseCaseProvider = Provider<ArchiveConversationUseCase>(
  (ref) {
    return ArchiveConversationUseCase(ref.watch(messagingRepositoryProvider));
  },
);

final class ArchiveConversationUseCase {
  const ArchiveConversationUseCase(this._repository);

  final MessagingRepository _repository;

  Future<void> call(String conversationId) {
    return _repository.archiveConversation(conversationId);
  }
}
