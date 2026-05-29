import '../../domain/entities/resume_skills.dart';

final class ResumeSkillsDto {
  const ResumeSkillsDto({
    required this.skills,
    required this.langs,
    required this.interests,
  });

  final List<String> skills;
  final List<String> langs;
  final List<String> interests;

  factory ResumeSkillsDto.fromJson(Object? json) {
    final map = json is Map<String, dynamic> ? json : const {};
    return ResumeSkillsDto(
      skills: _strings(map['skills']),
      langs: _strings(map['langs'] ?? map['languages']),
      interests: _strings(map['interests']),
    );
  }

  factory ResumeSkillsDto.fromEntity(ResumeSkills skills) {
    return ResumeSkillsDto(
      skills: skills.skills,
      langs: skills.langs,
      interests: skills.interests,
    );
  }

  ResumeSkills toDomain() {
    return ResumeSkills(skills: skills, langs: langs, interests: interests);
  }

  Map<String, dynamic> toJson() {
    return {'skills': skills, 'langs': langs, 'interests': interests};
  }

  static List<String> _strings(Object? value) {
    if (value is! List) {
      return const [];
    }
    return value
        .map((item) => item.toString().trim())
        .where((item) => item.isNotEmpty)
        .toList();
  }
}
