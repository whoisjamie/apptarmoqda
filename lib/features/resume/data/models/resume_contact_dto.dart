import '../../domain/entities/resume_contact.dart';

final class ResumeContactDto {
  const ResumeContactDto({
    required this.web,
    required this.linkedin,
    required this.telegram,
    required this.github,
    required this.x,
    required this.ig,
    required this.phone,
  });

  final String web;
  final String linkedin;
  final String telegram;
  final String github;
  final String x;
  final String ig;
  final String phone;

  factory ResumeContactDto.fromJson(Object? json) {
    final map = json is Map<String, dynamic> ? json : const {};
    return ResumeContactDto(
      web: _string(map['web'] ?? map['website']),
      linkedin: _string(map['linkedin']),
      telegram: _string(map['telegram']),
      github: _string(map['github']),
      x: _string(map['x'] ?? map['twitter']),
      ig: _string(map['ig'] ?? map['instagram']),
      phone: _string(map['phone']),
    );
  }

  factory ResumeContactDto.fromEntity(ResumeContact contact) {
    return ResumeContactDto(
      web: contact.web,
      linkedin: contact.linkedin,
      telegram: contact.telegram,
      github: contact.github,
      x: contact.x,
      ig: contact.ig,
      phone: contact.phone,
    );
  }

  ResumeContact toDomain() {
    return ResumeContact(
      web: web,
      linkedin: linkedin,
      telegram: telegram,
      github: github,
      x: x,
      ig: ig,
      phone: phone,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'web': web,
      'linkedin': linkedin,
      'telegram': telegram,
      'github': github,
      'x': x,
      'ig': ig,
      'phone': phone,
    };
  }

  static String _string(Object? value) => value?.toString().trim() ?? '';
}
