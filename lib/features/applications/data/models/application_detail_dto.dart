import '../../domain/entities/application_detail.dart';
import 'application_answer_dto.dart';
import 'application_dto.dart';
import 'interview_dto.dart';

final class ApplicationDetailDto {
  const ApplicationDetailDto({
    required this.application,
    required this.notes,
    required this.answers,
    required this.interviews,
  });

  final ApplicationDto application;
  final String notes;
  final List<ApplicationAnswerDto> answers;
  final List<InterviewDto> interviews;

  factory ApplicationDetailDto.fromJson(Map<String, dynamic> json) {
    final data = json['application'];
    final map = data is Map<String, dynamic> ? data : json;
    return ApplicationDetailDto(
      application: ApplicationDto.fromJson(map),
      notes: _notes(map['notes']),
      answers: _list(
        map['answers'] ?? map['screeningAnswers'],
      ).map(ApplicationAnswerDto.fromJson).toList(),
      interviews: _list(map['interviews']).map(InterviewDto.fromJson).toList(),
    );
  }

  ApplicationDetail toDomain() {
    return ApplicationDetail(
      application: application.toDomain(),
      notes: notes,
      answers: answers.map((answer) => answer.toDomain()).toList(),
      interviews: interviews.map((interview) => interview.toDomain()).toList(),
    );
  }

  static String _notes(Object? value) {
    if (value is String) return value.trim();
    if (value is List) return value.map((item) => item.toString()).join('\n');
    if (value is Map<String, dynamic>) return value.values.join('\n');
    return '';
  }

  static List<Object?> _list(Object? value) {
    return value is List ? value : const [];
  }
}
