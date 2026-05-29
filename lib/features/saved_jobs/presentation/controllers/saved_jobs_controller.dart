import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/api/api_exception.dart';
import '../../domain/usecases/get_saved_jobs_use_case.dart';
import '../../domain/usecases/remove_saved_job_use_case.dart';
import 'saved_jobs_state.dart';

final savedJobsControllerProvider =
    StateNotifierProvider.autoDispose<SavedJobsController, SavedJobsState>((
      ref,
    ) {
      return SavedJobsController(
        getSavedJobsUseCase: ref.watch(getSavedJobsUseCaseProvider),
        removeSavedJobUseCase: ref.watch(removeSavedJobUseCaseProvider),
      );
    });

final class SavedJobsController extends StateNotifier<SavedJobsState> {
  SavedJobsController({
    required GetSavedJobsUseCase getSavedJobsUseCase,
    required RemoveSavedJobUseCase removeSavedJobUseCase,
  }) : _getSavedJobsUseCase = getSavedJobsUseCase,
       _removeSavedJobUseCase = removeSavedJobUseCase,
       super(const SavedJobsState());

  final GetSavedJobsUseCase _getSavedJobsUseCase;
  final RemoveSavedJobUseCase _removeSavedJobUseCase;

  Future<void> load() async {
    state = state.copyWith(
      isLoading: true,
      clearError: true,
      clearActionError: true,
    );

    try {
      final result = await _getSavedJobsUseCase();
      state = state.copyWith(
        isLoading: false,
        jobs: result.jobs.map((job) => job.copyWith(isSaved: true)).toList(),
        total: result.total,
      );
    } catch (error) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: _messageFor(error),
      );
    }
  }

  Future<bool> remove(String id) async {
    state = state.copyWith(
      removingJobId: id,
      clearActionError: true,
      clearError: true,
    );

    try {
      await _removeSavedJobUseCase(id);
      final remainingJobs = state.jobs.where((job) => job.id != id).toList();
      state = state.copyWith(
        jobs: remainingJobs,
        total: state.total > 0 ? state.total - 1 : remainingJobs.length,
        clearRemovingJob: true,
      );
      return true;
    } catch (error) {
      state = state.copyWith(
        clearRemovingJob: true,
        actionErrorMessage: _messageFor(error),
      );
      return false;
    }
  }

  String _messageFor(Object error) {
    if (error is ApiException) {
      final statusCode = error.statusCode;
      if (statusCode == 401 || statusCode == 403) {
        return 'Sessiya muddati tugagan. Qayta tizimga kiring.';
      }
      if (statusCode != null && statusCode >= 500) {
        return 'Serverda vaqtinchalik muammo bor. Keyinroq urinib ko‘ring.';
      }
      return error.message;
    }
    return 'So‘rov bajarilmadi. Internet aloqasini tekshirib ko‘ring.';
  }
}
