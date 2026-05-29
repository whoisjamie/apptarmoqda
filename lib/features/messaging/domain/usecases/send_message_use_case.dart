import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/messaging_repository_impl.dart';
import '../entities/message.dart';
import '../repositories/messaging_repository.dart';

final sendMessageUseCaseProvider = Provider<SendMessageUseCase>((ref) {
  return SendMessageUseCase(ref.watch(messagingRepositoryProvider));
});

final class SendMessageUseCase {
  const SendMessageUseCase(this._repository);

  final MessagingRepository _repository;

  Future<Message> call({required String conversationId, required String text}) {
    return _repository.sendMessage(conversationId: conversationId, text: text);
  }
}
