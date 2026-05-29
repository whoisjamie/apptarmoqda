final class Message {
  const Message({
    required this.id,
    required this.text,
    this.senderName = '',
    this.createdAt = '',
    this.isMine = false,
  });

  final String id;
  final String text;
  final String senderName;
  final String createdAt;
  final bool isMine;
}
