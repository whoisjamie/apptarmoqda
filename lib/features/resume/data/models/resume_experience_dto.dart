import '../../domain/entities/resume_experience.dart';

final class ResumeExperienceDto {
  const ResumeExperienceDto({
    required this.id,
    required this.title,
    required this.company,
    required this.location,
    this.start,
    this.end,
    required this.current,
    required this.desc,
  });

  final String id;
  final String title;
  final String company;
  final String location;
  final int? start;
  final int? end;
  final bool current;
  final String desc;

  factory ResumeExperienceDto.fromJson(Object? json) {
    final map = json is Map<String, dynamic> ? json : const {};
    return ResumeExperienceDto(
      id: _string(map['_id'] ?? map['id']),
      title: _string(map['title']),
      company: _string(map['company']),
      location: _string(map['location']),
      start: _int(map['start']),
      end: _int(map['end']),
      current: map['current'] == true,
      desc: _string(map['desc'] ?? map['description']),
    );
  }

  factory ResumeExperienceDto.fromEntity(ResumeExperience experience) {
    return ResumeExperienceDto(
      id: experience.id,
      title: experience.title,
      company: experience.company,
      location: experience.location,
      start: experience.start,
      end: experience.end,
      current: experience.current,
      desc: experience.desc,
    );
  }

  ResumeExperience toDomain() {
    return ResumeExperience(
      id: id,
      title: title,
      company: company,
      location: location,
      start: start,
      end: end,
      current: current,
      desc: desc,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id.isNotEmpty) '_id': id,
      'title': title,
      'company': company,
      'location': location,
      if (start != null) 'start': start,
      if (!current && end != null) 'end': end,
      'current': current,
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
