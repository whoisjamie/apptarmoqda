import '../entities/resume.dart';
import '../entities/resume_basics.dart';
import '../entities/resume_contact.dart';
import '../entities/resume_education.dart';
import '../entities/resume_experience.dart';
import '../entities/resume_job_preferences.dart';
import '../entities/resume_skills.dart';

abstract interface class ResumeRepository {
  Future<Resume> getResume();

  Future<ResumeBasics> updateBasics(String resumeId, ResumeBasics basics);

  Future<ResumeContact> updateContact(ResumeContact contact);

  Future<ResumeExperience> upsertExperience(ResumeExperience experience);

  Future<void> deleteExperience(int oneBasedIndex);

  Future<ResumeEducation> upsertEducation(ResumeEducation education);

  Future<void> deleteEducation(int oneBasedIndex);

  Future<ResumeSkills> updateSkills(ResumeSkills skills);

  Future<ResumeJobPreferences> updateJobPreferences(
    ResumeJobPreferences preferences,
  );

  Future<String> uploadAvatar({
    required String filePath,
    required String fileName,
  });

  Future<String> uploadResumeFile({
    required String filePath,
    required String fileName,
  });
}
