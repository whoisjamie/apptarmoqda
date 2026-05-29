import '../../domain/entities/application_answer.dart';

final class ApplicationAnswerDto {
  const ApplicationAnswerDto({required this.question, required this.answer});

  final String question;
  final String answer;

  factory ApplicationAnswerDto.fromJson(Object? json) {
    final map = json is Map<String, dynamic> ? json : const {};
    return ApplicationAnswerDto(
      question: _string(map['question']),
      answer: _string(map['answer']),
    );
  }

  factory ApplicationAnswerDto.fromEntity(ApplicationAnswer answer) {
    return ApplicationAnswerDto(
      question: answer.question,
      answer: answer.answer,
    );
  }

  ApplicationAnswer toDomain() {
    return ApplicationAnswer(question: question, answer: answer);
  }

  Map<String, dynamic> toJson() {
    return {'question': question, 'answer': answer};
  }

  static String _string(Object? value) => value?.toString().trim() ?? '';
}
