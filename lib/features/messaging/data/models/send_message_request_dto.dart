final class SendMessageRequestDto {
  const SendMessageRequestDto({required this.text});

  final String text;

  Map<String, dynamic> toJson() {
    return {
      'text': text,
      'messageType': 'text',
      'metadata': <String, dynamic>{},
    };
  }
}
