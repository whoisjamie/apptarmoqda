import '../../domain/entities/conversation.dart';

final class InboxState {
  const InboxState({
    this.isLoading = false,
    this.isRefreshing = false,
    this.errorMessage,
    this.conversations = const [],
    this.lastPollTimestamp,
  });

  final bool isLoading;
  final bool isRefreshing;
  final String? errorMessage;
  final List<Conversation> conversations;
  final int? lastPollTimestamp;

  int get unreadCount {
    return conversations.fold<int>(
      0,
      (total, conversation) => total + conversation.unreadCount,
    );
  }

  InboxState copyWith({
    bool? isLoading,
    bool? isRefreshing,
    String? errorMessage,
    bool clearError = false,
    List<Conversation>? conversations,
    int? lastPollTimestamp,
  }) {
    return InboxState(
      isLoading: isLoading ?? this.isLoading,
      isRefreshing: isRefreshing ?? this.isRefreshing,
      errorMessage: clearError ? null : errorMessage ?? this.errorMessage,
      conversations: conversations ?? this.conversations,
      lastPollTimestamp: lastPollTimestamp ?? this.lastPollTimestamp,
    );
  }
}
