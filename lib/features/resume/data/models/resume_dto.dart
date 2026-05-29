import '../../domain/entities/resume.dart';
import 'resume_basics_dto.dart';
import 'resume_contact_dto.dart';
import 'resume_education_dto.dart';
import 'resume_experience_dto.dart';
import 'resume_job_preferences_dto.dart';
import 'resume_skills_dto.dart';

final class ResumeDto {
  const ResumeDto({
    required this.id,
    required this.email,
    required this.avatarUrl,
    required this.resumeFileUrl,
    required this.basics,
    required this.contact,
    required this.experience,
    required this.education,
    required this.skills,
    required this.jobPreferences,
  });

  final String id;
  final String email;
  final String avatarUrl;
  final String resumeFileUrl;
  final ResumeBasicsDto basics;
  final ResumeContactDto contact;
  final List<ResumeExperienceDto> experience;
  final List<ResumeEducationDto> education;
  final ResumeSkillsDto skills;
  final ResumeJobPreferencesDto jobPreferences;

  factory ResumeDto.fromJson({
    required Map<String, dynamic> resumeJson,
    required Map<String, dynamic> profileJson,
  }) {
    final resume = _map(resumeJson['resume'] ?? resumeJson);
    final profile = _map(profileJson['profile'] ?? profileJson['user']);
    final profileSource = profile.isEmpty ? profileJson : profile;

    return ResumeDto(
      id: _string(resume['_id'] ?? resume['id']),
      email: _string(profileSource['email'] ?? resume['email']),
      avatarUrl: _string(
        profileSource['avatar'] ??
            profileSource['avatarUrl'] ??
            profileSource['image'] ??
            resume['avatarUrl'],
      ),
      resumeFileUrl: _string(
        resume['resumeUrl'] ??
            resume['fileUrl'] ??
            resume['cvUrl'] ??
            resume['file'] ??
            resume['resumeFileUrl'],
      ),
      basics: ResumeBasicsDto.fromJson(resume['basics']),
      contact: ResumeContactDto.fromJson(resume['contact']),
      experience: _list(
        resume['experience'],
      ).map(ResumeExperienceDto.fromJson).toList(),
      education: _list(
        resume['education'],
      ).map(ResumeEducationDto.fromJson).toList(),
      skills: ResumeSkillsDto.fromJson(resume),
      jobPreferences: ResumeJobPreferencesDto.fromJson(
        resume['jobPref'] ?? resume['jobPreferences'] ?? resume['jobpref'],
      ),
    );
  }

  Resume toDomain() {
    return Resume(
      id: id,
      email: email,
      avatarUrl: avatarUrl,
      resumeFileUrl: resumeFileUrl,
      basics: basics.toDomain(),
      contact: contact.toDomain(),
      experience: experience.map((item) => item.toDomain()).toList(),
      education: education.map((item) => item.toDomain()).toList(),
      skills: skills.toDomain(),
      jobPreferences: jobPreferences.toDomain(),
    );
  }

  static Map<String, dynamic> _map(Object? value) {
    return value is Map<String, dynamic> ? value : const {};
  }

  static List<Object?> _list(Object? value) {
    return value is List ? value : const [];
  }

  static String _string(Object? value) => value?.toString().trim() ?? '';
}
