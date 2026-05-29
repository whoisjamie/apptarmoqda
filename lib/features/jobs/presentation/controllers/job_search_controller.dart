import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/api/api_exception.dart';
import '../../../auth/presentation/controllers/auth_controller.dart';
import '../../domain/entities/job.dart';
import '../../domain/entities/job_search_query.dart';
import '../../domain/usecases/save_job_use_case.dart';
import '../../domain/usecases/search_jobs_use_case.dart';
import '../../domain/usecases/unsave_job_use_case.dart';
import 'job_action_result.dart';
import 'job_search_state.dart';

final jobSearchControllerProvider =
    StateNotifierProvider<JobSearchController, JobSearchState>((ref) {
      return JobSearchController(
        ref: ref,
        searchJobsUseCase: ref.watch(searchJobsUseCaseProvider),
        saveJobUseCase: ref.watch(saveJobUseCaseProvider),
        unsaveJobUseCase: ref.watch(unsaveJobUseCaseProvider),
      );
    });

final class JobSearchController extends StateNotifier<JobSearchState> {
  JobSearchController({
    required Ref ref,
    required SearchJobsUseCase searchJobsUseCase,
    required SaveJobUseCase saveJobUseCase,
    required UnsaveJobUseCase unsaveJobUseCase,
  }) : _ref = ref,
       _searchJobsUseCase = searchJobsUseCase,
       _saveJobUseCase = saveJobUseCase,
       _unsaveJobUseCase = unsaveJobUseCase,
       super(const JobSearchState());

  final Ref _ref;
  final SearchJobsUseCase _searchJobsUseCase;
  final SaveJobUseCase _saveJobUseCase;
  final UnsaveJobUseCase _unsaveJobUseCase;

  Future<void> loadInitial() {
    return search(const JobSearchQuery());
  }

  Future<void> retry() {
    return search(state.query);
  }

  Future<void> search(JobSearchQuery query) async {
    state = state.copyWith(isLoading: true, clearError: true, query: query);
    try {
      final result = await _searchJobsUseCase(query);
      state = state.copyWith(
        isLoading: false,
        jobs: result.jobs,
        total: result.total,
        page: result.page,
        pages: result.pages,
      );
    } catch (error) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: _messageFor(error),
        jobs: const [],
      );
    }
  }

  Future<void> searchKeyword(String keyword) {
    return search(
      state.query.copyWith(
        search: keyword.trim().isEmpty ? null : keyword.trim(),
        clearSearch: keyword.trim().isEmpty,
        page: 1,
      ),
    );
  }

  Future<JobActionResult> toggleSave(Job job) async {
    final isAuthenticated = _ref.read(authControllerProvider).isAuthenticated;
    if (!isAuthenticated) {
      return JobActionResult.loginRequired;
    }

    state = state.copyWith(savingJobIds: {...state.savingJobIds, job.id});
    try {
      if (job.isSaved) {
        await _unsaveJobUseCase(job.id);
      } else {
        await _saveJobUseCase(job.id);
      }
      state = state.copyWith(
        jobs: [
          for (final item in state.jobs)
            if (item.id == job.id)
              item.copyWith(isSaved: !job.isSaved)
            else
              item,
        ],
        savingJobIds: {...state.savingJobIds}..remove(job.id),
      );
      return JobActionResult.success;
    } catch (error) {
      state = state.copyWith(
        errorMessage: _messageFor(error),
        savingJobIds: {...state.savingJobIds}..remove(job.id),
      );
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
    return 'Ishlar yuklanmadi. Internet aloqasini tekshiring.';
  }
}
