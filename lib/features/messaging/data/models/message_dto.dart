import '../../domain/entities/message.dart';

final class MessageDto {
  const MessageDto({
    required this.id,
    required this.text,
    required this.senderName,
    required this.createdAt,
    required this.isMine,
  });

  final String id;
  final String text;
  final String senderName;
  final String createdAt;
  final bool isMine;

  factory MessageDto.fromJson(Object? json) {
    if (json is String) {
      return MessageDto(
        id: '',
        text: json,
        senderName: '',
        createdAt: '',
        isMine: false,
      );
    }
    final map = json is Map<String, dynamic> ? json : const <String, dynamic>{};
    final sender = map['sender'] ?? map['from'];
    final senderMap = sender is Map<String, dynamic>
        ? sender
        : const <String, dynamic>{};
    return MessageDto(
      id: _string(map['_id'] ?? map['id']),
      text: _string(map['text'] ?? map['body'] ?? map['message']),
      senderName: _string(
        map['senderName'] ?? senderMap['name'] ?? senderMap['username'],
      ),
      createdAt: _string(map['createdAt'] ?? map['sentAt']),
      isMine:
          map['mine'] == true || map['isMine'] == true || map['fromMe'] == true,
    );
  }

  Message toDomain() {
    return Message(
      id: id,
      text: text,
      senderName: senderName,
      createdAt: createdAt,
      isMine: isMine,
    );
  }

  static String _string(Object? value) => value?.toString().trim() ?? '';
}
