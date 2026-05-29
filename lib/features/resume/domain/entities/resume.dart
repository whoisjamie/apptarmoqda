import 'resume_basics.dart';
import 'resume_contact.dart';
import 'resume_education.dart';
import 'resume_experience.dart';
import 'resume_job_preferences.dart';
import 'resume_skills.dart';

final class Resume {
  const Resume({
    this.id = '',
    this.email = '',
    this.avatarUrl = '',
    this.resumeFileUrl = '',
    this.basics = const ResumeBasics(),
    this.contact = const ResumeContact(),
    this.experience = const [],
    this.education = const [],
    this.skills = const ResumeSkills(),
    this.jobPreferences = const ResumeJobPreferences(),
  });

  final String id;
  final String email;
  final String avatarUrl;
  final String resumeFileUrl;
  final ResumeBasics basics;
  final ResumeContact contact;
  final List<ResumeExperience> experience;
  final List<ResumeEducation> education;
  final ResumeSkills skills;
  final ResumeJobPreferences jobPreferences;

  double get completion {
    var completed = 0;
    if (basics.hasCoreInfo) completed++;
    if (contact.hasPrimaryContact || email.trim().isNotEmpty) completed++;
    if (experience.isNotEmpty) completed++;
    if (education.isNotEmpty) completed++;
    if (skills.skills.length >= 3) completed++;
    if (jobPreferences.hasAny) completed++;
    if (resumeFileUrl.trim().isNotEmpty) completed++;
    return completed / 7;
  }

  Resume copyWith({
    String? avatarUrl,
    String? resumeFileUrl,
    ResumeBasics? basics,
    ResumeContact? contact,
    List<ResumeExperience>? experience,
    List<ResumeEducation>? education,
    ResumeSkills? skills,
    ResumeJobPreferences? jobPreferences,
  }) {
    return Resume(
      id: id,
      email: email,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      resumeFileUrl: resumeFileUrl ?? this.resumeFileUrl,
      basics: basics ?? this.basics,
      contact: contact ?? this.contact,
      experience: experience ?? this.experience,
      education: education ?? this.education,
      skills: skills ?? this.skills,
      jobPreferences: jobPreferences ?? this.jobPreferences,
    );
  }
}
