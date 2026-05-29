import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/messaging_repository_impl.dart';
import '../entities/conversation.dart';
import '../repositories/messaging_repository.dart';

final getConversationsUseCaseProvider = Provider<GetConversationsUseCase>((
  ref,
) {
  return GetConversationsUseCase(ref.watch(messagingRepositoryProvider));
});

final class GetConversationsUseCase {
  const GetConversationsUseCase(this._repository);

  final MessagingRepository _repository;

  Future<List<Conversation>> call() {
    return _repository.getConversations();
  }
}
