import '../../domain/entities/conversation.dart';

final class ConversationState {
  const ConversationState({
    this.isLoading = false,
    this.isSending = false,
    this.isArchiving = false,
    this.errorMessage,
    this.conversation,
  });

  final bool isLoading;
  final bool isSending;
  final bool isArchiving;
  final String? errorMessage;
  final Conversation? conversation;

  ConversationState copyWith({
    bool? isLoading,
    bool? isSending,
    bool? isArchiving,
    String? errorMessage,
    bool clearError = false,
    Conversation? conversation,
  }) {
    return ConversationState(
      isLoading: isLoading ?? this.isLoading,
      isSending: isSending ?? this.isSending,
      isArchiving: isArchiving ?? this.isArchiving,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
      conversation: conversation ?? this.conversation,
    );
  }
}
