import '../../domain/entities/resume_education.dart';

final class ResumeEducationDto {
  const ResumeEducationDto({
    required this.id,
    required this.school,
    required this.degree,
    required this.field,
    this.start,
    this.end,
    required this.grade,
    required this.desc,
  });

  final String id;
  final String school;
  final String degree;
  final String field;
  final int? start;
  final int? end;
  final String grade;
  final String desc;

  factory ResumeEducationDto.fromJson(Object? json) {
    final map = json is Map<String, dynamic> ? json : const {};
    return ResumeEducationDto(
      id: _string(map['_id'] ?? map['id']),
      school: _string(map['school']),
      degree: _string(map['degree']),
      field: _string(map['field']),
      start: _int(map['start']),
      end: _int(map['end']),
      grade: _string(map['grade']),
      desc: _string(map['desc'] ?? map['description']),
    );
  }

  factory ResumeEducationDto.fromEntity(ResumeEducation education) {
    return ResumeEducationDto(
      id: education.id,
      school: education.school,
      degree: education.degree,
      field: education.field,
      start: education.start,
      end: education.end,
      grade: education.grade,
      desc: education.desc,
    );
  }

  ResumeEducation toDomain() {
    return ResumeEducation(
      id: id,
      school: school,
      degree: degree,
      field: field,
      start: start,
      end: end,
      grade: grade,
      desc: desc,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id.isNotEmpty) '_id': id,
      'school': school,
      'degree': degree,
      'field': field,
      if (start != null) 'start': start,
      if (end != null) 'end': end,
      'grade': grade,
      'desc': desc,
    };
  }

  static String _string(Object? value) => value?.toString().trim() ?? '';

  static int? _int(Object? value) {
    if (value is int) return value;
    if (value is num) return value.round();
    return int.tryParse(value?.toString() ?? '');
  }
}
