import '../../domain/entities/interview.dart';

final class InterviewDto {
  const InterviewDto({
    required this.id,
    required this.title,
    required this.type,
    required this.scheduledAt,
    required this.duration,
    required this.location,
  });

  final String id;
  final String title;
  final String type;
  final String scheduledAt;
  final String duration;
  final String location;

  factory InterviewDto.fromJson(Object? json) {
    final map = json is Map<String, dynamic> ? json : const {};
    return InterviewDto(
      id: _string(map['_id'] ?? map['id']),
      title: _string(map['title'] ?? map['jobTitle']),
      type: _string(map['type']),
      scheduledAt: _string(map['scheduledAt'] ?? map['date']),
      duration: _string(map['duration']),
      location: _string(map['location']),
    );
  }

  Interview toDomain() {
    return Interview(
      id: id,
      title: title,
      type: type,
      scheduledAt: scheduledAt,
      duration: duration,
      location: location,
    );
  }

  static String _string(Object? value) => value?.toString().trim() ?? '';
}
