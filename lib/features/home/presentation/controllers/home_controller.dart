import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/api/api_exception.dart';
import '../../../jobs/domain/entities/job.dart';
import '../../../jobs/domain/usecases/save_job_use_case.dart';
import '../../../jobs/domain/usecases/unsave_job_use_case.dart';
import '../../domain/usecases/get_home_dashboard_use_case.dart';
import '../../domain/usecases/get_recommended_jobs_use_case.dart';
import 'home_state.dart';

final homeControllerProvider =
    StateNotifierProvider.autoDispose<HomeController, HomeState>((ref) {
      return HomeController(
        getDashboardUseCase: ref.watch(getHomeDashboardUseCaseProvider),
        getRecommendedJobsUseCase: ref.watch(getRecommendedJobsUseCaseProvider),
        saveJobUseCase: ref.watch(saveJobUseCaseProvider),
        unsaveJobUseCase: ref.watch(unsaveJobUseCaseProvider),
      );
    });

final class HomeController extends StateNotifier<HomeState> {
  HomeController({
    required GetHomeDashboardUseCase getDashboardUseCase,
    required GetRecommendedJobsUseCase getRecommendedJobsUseCase,
    required SaveJobUseCase saveJobUseCase,
    required UnsaveJobUseCase unsaveJobUseCase,
  }) : _getDashboardUseCase = getDashboardUseCase,
       _getRecommendedJobsUseCase = getRecommendedJobsUseCase,
       _saveJobUseCase = saveJobUseCase,
       _unsaveJobUseCase = unsaveJobUseCase,
       super(const HomeState());

  final GetHomeDashboardUseCase _getDashboardUseCase;
  final GetRecommendedJobsUseCase _getRecommendedJobsUseCase;
  final SaveJobUseCase _saveJobUseCase;
  final UnsaveJobUseCase _unsaveJobUseCase;

  Future<void> load() async {
    state = state.copyWith(
      isLoading: true,
      clearError: true,
      clearActionError: true,
    );

    try {
      final dashboardFuture = _getDashboardUseCase();
      final recommendedJobsFuture = _getRecommendedJobsUseCase();
      final dashboard = await dashboardFuture;
      final recommendedJobs = await recommendedJobsFuture;

      state = state.copyWith(
        isLoading: false,
        dashboard: dashboard,
        recommendedJobs: recommendedJobs,
      );
    } catch (error) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: _messageFor(error),
      );
    }
  }

  Future<bool> toggleRecommendedSave(Job job) async {
    state = state.copyWith(
      savingJobId: job.id,
      clearActionError: true,
      clearError: true,
    );

    try {
      if (job.isSaved) {
        await _unsaveJobUseCase(job.id);
      } else {
        await _saveJobUseCase(job.id);
      }

      state = state.copyWith(
        recommendedJobs: state.recommendedJobs
            .map(
              (item) => item.id == job.id
                  ? item.copyWith(isSaved: !job.isSaved)
                  : item,
            )
            .toList(),
        clearSavingJob: true,
      );
      return true;
    } catch (error) {
      state = state.copyWith(
        clearSavingJob: true,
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
