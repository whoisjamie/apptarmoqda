import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/api/api_exception.dart';
import '../../domain/entities/resume_basics.dart';
import '../../domain/entities/resume_contact.dart';
import '../../domain/entities/resume_education.dart';
import '../../domain/entities/resume_experience.dart';
import '../../domain/entities/resume_job_preferences.dart';
import '../../domain/entities/resume_skills.dart';
import '../../domain/usecases/delete_resume_education_use_case.dart';
import '../../domain/usecases/delete_resume_experience_use_case.dart';
import '../../domain/usecases/get_resume_use_case.dart';
import '../../domain/usecases/update_job_preferences_use_case.dart';
import '../../domain/usecases/update_resume_basics_use_case.dart';
import '../../domain/usecases/update_resume_contact_use_case.dart';
import '../../domain/usecases/update_resume_skills_use_case.dart';
import '../../domain/usecases/upload_avatar_use_case.dart';
import '../../domain/usecases/upload_resume_file_use_case.dart';
import '../../domain/usecases/upsert_resume_education_use_case.dart';
import '../../domain/usecases/upsert_resume_experience_use_case.dart';
import 'resume_state.dart';

final resumeControllerProvider =
    StateNotifierProvider<ResumeController, ResumeState>((ref) {
      return ResumeController(
        getResumeUseCase: ref.watch(getResumeUseCaseProvider),
        updateBasicsUseCase: ref.watch(updateResumeBasicsUseCaseProvider),
        updateContactUseCase: ref.watch(updateResumeContactUseCaseProvider),
        upsertExperienceUseCase: ref.watch(
          upsertResumeExperienceUseCaseProvider,
        ),
        deleteExperienceUseCase: ref.watch(
          deleteResumeExperienceUseCaseProvider,
        ),
        upsertEducationUseCase: ref.watch(upsertResumeEducationUseCaseProvider),
        deleteEducationUseCase: ref.watch(deleteResumeEducationUseCaseProvider),
        updateSkillsUseCase: ref.watch(updateResumeSkillsUseCaseProvider),
        updateJobPreferencesUseCase: ref.watch(
          updateJobPreferencesUseCaseProvider,
        ),
        uploadAvatarUseCase: ref.watch(uploadAvatarUseCaseProvider),
        uploadResumeFileUseCase: ref.watch(uploadResumeFileUseCaseProvider),
      );
    });

final class ResumeController extends StateNotifier<ResumeState> {
  ResumeController({
    required GetResumeUseCase getResumeUseCase,
    required UpdateResumeBasicsUseCase updateBasicsUseCase,
    required UpdateResumeContactUseCase updateContactUseCase,
    required UpsertResumeExperienceUseCase upsertExperienceUseCase,
    required DeleteResumeExperienceUseCase deleteExperienceUseCase,
    required UpsertResumeEducationUseCase upsertEducationUseCase,
    required DeleteResumeEducationUseCase deleteEducationUseCase,
    required UpdateResumeSkillsUseCase updateSkillsUseCase,
    required UpdateJobPreferencesUseCase updateJobPreferencesUseCase,
    required UploadAvatarUseCase uploadAvatarUseCase,
    required UploadResumeFileUseCase uploadResumeFileUseCase,
  }) : _getResumeUseCase = getResumeUseCase,
       _updateBasicsUseCase = updateBasicsUseCase,
       _updateContactUseCase = updateContactUseCase,
       _upsertExperienceUseCase = upsertExperienceUseCase,
       _deleteExperienceUseCase = deleteExperienceUseCase,
       _upsertEducationUseCase = upsertEducationUseCase,
       _deleteEducationUseCase = deleteEducationUseCase,
       _updateSkillsUseCase = updateSkillsUseCase,
       _updateJobPreferencesUseCase = updateJobPreferencesUseCase,
       _uploadAvatarUseCase = uploadAvatarUseCase,
       _uploadResumeFileUseCase = uploadResumeFileUseCase,
       super(const ResumeState());

  static const maxAvatarBytes = 6 * 1024 * 1024;
  static const maxResumeBytes = 5 * 1024 * 1024;

  final GetResumeUseCase _getResumeUseCase;
  final UpdateResumeBasicsUseCase _updateBasicsUseCase;
  final UpdateResumeContactUseCase _updateContactUseCase;
  final UpsertResumeExperienceUseCase _upsertExperienceUseCase;
  final DeleteResumeExperienceUseCase _deleteExperienceUseCase;
  final UpsertResumeEducationUseCase _upsertEducationUseCase;
  final DeleteResumeEducationUseCase _deleteEducationUseCase;
  final UpdateResumeSkillsUseCase _updateSkillsUseCase;
  final UpdateJobPreferencesUseCase _updateJobPreferencesUseCase;
  final UploadAvatarUseCase _uploadAvatarUseCase;
  final UploadResumeFileUseCase _uploadResumeFileUseCase;

  Future<void> load() async {
    state = state.copyWith(
      isLoading: true,
      clearError: true,
      clearSuccess: true,
    );
    try {
      final resume = await _getResumeUseCase();
      state = state.copyWith(isLoading: false, resume: resume);
    } catch (error) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: _messageFor(error),
      );
    }
  }

  Future<bool> updateBasics(ResumeBasics basics) {
    final resume = state.resume;
    if (resume == null) {
      return _failMissingResume();
    }
    return _save(() async {
      final updated = await _updateBasicsUseCase(resume.id, basics);
      state = state.copyWith(
        resume: state.resume?.copyWith(basics: updated),
        successMessage: 'Asosiy ma’lumotlar saqlandi.',
      );
    });
  }

  Future<bool> updateContact(ResumeContact contact) {
    return _save(() async {
      final updated = await _updateContactUseCase(contact);
      state = state.copyWith(
        resume: state.resume?.copyWith(contact: updated),
        successMessage: 'Aloqa ma’lumotlari saqlandi.',
      );
    });
  }

  Future<bool> upsertExperience(ResumeExperience experience) {
    return _save(() async {
      await _upsertExperienceUseCase(experience);
      await load();
      state = state.copyWith(successMessage: 'Tajriba saqlandi.');
    });
  }

  Future<bool> deleteExperienceAt(int zeroBasedIndex) {
    return _save(() async {
      await _deleteExperienceUseCase(zeroBasedIndex + 1);
      final current = state.resume;
      if (current != null) {
        final updated = [...current.experience]..removeAt(zeroBasedIndex);
        state = state.copyWith(resume: current.copyWith(experience: updated));
      }
      state = state.copyWith(successMessage: 'Tajriba o‘chirildi.');
    });
  }

  Future<bool> upsertEducation(ResumeEducation education) {
    return _save(() async {
      await _upsertEducationUseCase(education);
      await load();
      state = state.copyWith(successMessage: 'Ta’lim ma’lumoti saqlandi.');
    });
  }

  Future<bool> deleteEducationAt(int zeroBasedIndex) {
    return _save(() async {
      await _deleteEducationUseCase(zeroBasedIndex + 1);
      final current = state.resume;
      if (current != null) {
        final updated = [...current.education]..removeAt(zeroBasedIndex);
        state = state.copyWith(resume: current.copyWith(education: updated));
      }
      state = state.copyWith(successMessage: 'Ta’lim ma’lumoti o‘chirildi.');
    });
  }

  Future<bool> updateSkills(ResumeSkills skills) {
    return _save(() async {
      final updated = await _updateSkillsUseCase(skills);
      state = state.copyWith(
        resume: state.resume?.copyWith(skills: updated),
        successMessage: 'Ko‘nikmalar saqlandi.',
      );
    });
  }

  Future<bool> updateJobPreferences(ResumeJobPreferences preferences) {
    return _save(() async {
      final updated = await _updateJobPreferencesUseCase(preferences);
      state = state.copyWith(
        resume: state.resume?.copyWith(jobPreferences: updated),
        successMessage: 'Ish xohishlari saqlandi.',
      );
    });
  }

  Future<bool> uploadAvatar({
    required String filePath,
    required String fileName,
    required int sizeBytes,
  }) async {
    if (sizeBytes > maxAvatarBytes) {
      state = state.copyWith(
        errorMessage: 'Avatar fayli 6MB dan katta bo‘lmasligi kerak.',
      );
      return false;
    }

    state = state.copyWith(
      isUploadingAvatar: true,
      clearError: true,
      clearSuccess: true,
    );
    try {
      final url = await _uploadAvatarUseCase(
        filePath: filePath,
        fileName: fileName,
      );
      if (url.isEmpty) {
        await load();
      }
      state = state.copyWith(
        isUploadingAvatar: false,
        resume: url.isEmpty
            ? state.resume
            : state.resume?.copyWith(avatarUrl: url),
        successMessage: 'Avatar yuklandi.',
      );
      return true;
    } catch (error) {
      state = state.copyWith(
        isUploadingAvatar: false,
        errorMessage: _messageFor(error),
      );
      return false;
    }
  }

  Future<bool> uploadResumeFile({
    required String filePath,
    required String fileName,
    required int sizeBytes,
  }) async {
    if (sizeBytes > maxResumeBytes) {
      state = state.copyWith(
        errorMessage: 'Rezyume fayli 5MB dan katta bo‘lmasligi kerak.',
      );
      return false;
    }

    state = state.copyWith(
      isUploadingResume: true,
      clearError: true,
      clearSuccess: true,
    );
    try {
      final url = await _uploadResumeFileUseCase(
        filePath: filePath,
        fileName: fileName,
      );
      if (url.isEmpty) {
        await load();
      }
      state = state.copyWith(
        isUploadingResume: false,
        resume: url.isEmpty
            ? state.resume
            : state.resume?.copyWith(resumeFileUrl: url),
        successMessage: 'Rezyume fayli yuklandi.',
      );
      return true;
    } catch (error) {
      state = state.copyWith(
        isUploadingResume: false,
        errorMessage: _messageFor(error),
      );
      return false;
    }
  }

  Future<bool> _save(Future<void> Function() action) async {
    state = state.copyWith(
      isSaving: true,
      clearError: true,
      clearSuccess: true,
    );
    try {
      await action();
      state = state.copyWith(isSaving: false);
      return true;
    } catch (error) {
      state = state.copyWith(isSaving: false, errorMessage: _messageFor(error));
      return false;
    }
  }

  Future<bool> _failMissingResume() async {
    state = state.copyWith(errorMessage: 'Avval rezyumeni yuklang.');
    return false;
  }

  String _messageFor(Object error) {
    if (error is ApiException) {
      final statusCode = error.statusCode;
      if (statusCode == 401 || statusCode == 403) {
        return 'Profilni tahrirlash uchun tizimga qayta kiring.';
      }
      if (statusCode != null && statusCode >= 500) {
        return 'Serverda vaqtinchalik muammo bor. Keyinroq urinib ko‘ring.';
      }
      return error.message;
    }
    return 'So‘rov bajarilmadi. Internet aloqasini tekshirib ko‘ring.';
  }
}
