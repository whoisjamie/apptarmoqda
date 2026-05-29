import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/api/api_exception.dart';
import '../../../auth/presentation/controllers/auth_controller.dart';
import '../../domain/usecases/get_job_detail_use_case.dart';
import '../../domain/usecases/save_job_use_case.dart';
import '../../domain/usecases/unsave_job_use_case.dart';
import 'job_action_result.dart';
import 'job_detail_state.dart';

final jobDetailControllerProvider = StateNotifierProvider.family
    .autoDispose<JobDetailController, JobDetailState, String>((ref, jobId) {
      return JobDetailController(
        ref: ref,
        jobId: jobId,
        getJobDetailUseCase: ref.watch(getJobDetailUseCaseProvider),
        saveJobUseCase: ref.watch(saveJobUseCaseProvider),
        unsaveJobUseCase: ref.watch(unsaveJobUseCaseProvider),
      )..load();
    });

final class JobDetailController extends StateNotifier<JobDetailState> {
  JobDetailController({
    required Ref ref,
    required String jobId,
    required GetJobDetailUseCase getJobDetailUseCase,
    required SaveJobUseCase saveJobUseCase,
    required UnsaveJobUseCase unsaveJobUseCase,
  }) : _ref = ref,
       _jobId = jobId,
       _getJobDetailUseCase = getJobDetailUseCase,
       _saveJobUseCase = saveJobUseCase,
       _unsaveJobUseCase = unsaveJobUseCase,
       super(const JobDetailState());

  final Ref _ref;
  final String _jobId;
  final GetJobDetailUseCase _getJobDetailUseCase;
  final SaveJobUseCase _saveJobUseCase;
  final UnsaveJobUseCase _unsaveJobUseCase;

  Future<void> load() async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final job = await _getJobDetailUseCase(_jobId);
      state = state.copyWith(isLoading: false, job: job);
    } catch (error) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: _messageFor(error),
      );
    }
  }

  Future<JobActionResult> toggleSave() async {
    final job = state.job;
    if (job == null) {
      return JobActionResult.failure;
    }

    final isAuthenticated = _ref.read(authControllerProvider).isAuthenticated;
    if (!isAuthenticated) {
      return JobActionResult.loginRequired;
    }

    state = state.copyWith(isSaving: true, clearError: true);
    try {
      if (job.isSaved) {
        await _unsaveJobUseCase(job.id);
      } else {
        await _saveJobUseCase(job.id);
      }
      state = state.copyWith(
        isSaving: false,
        job: job.copyWith(isSaved: !job.isSaved),
      );
      return JobActionResult.success;
    } catch (error) {
      state = state.copyWith(isSaving: false, errorMessage: _messageFor(error));
      return JobActionResult.failure;
    }
  }

  String _messageFor(Object error) {
    if (error is ApiException) {
      final statusCode = error.statusCode;
      if (statusCode == 401) {
        return 'Saqlash uchun tizimga kiring.';
      }
      if (statusCode == 404) {
        return 'Vakansiya topilmadi.';
      }
      if (statusCode != null && statusCode >= 500) {
        return 'Serverda vaqtinchalik muammo bor. Keyinroq urinib ko‘ring.';
      }
      return error.message;
    }
    return 'Vakansiya yuklanmadi. Internet aloqasini tekshiring.';
  }
}
