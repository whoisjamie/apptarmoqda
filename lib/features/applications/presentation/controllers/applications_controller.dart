import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/api/api_exception.dart';
import '../../domain/entities/application_stage.dart';
import '../../domain/usecases/get_applications_use_case.dart';
import '../../domain/usecases/get_upcoming_interviews_use_case.dart';
import 'applications_state.dart';

final applicationsControllerProvider =
    StateNotifierProvider<ApplicationsController, ApplicationsState>((ref) {
      return ApplicationsController(
        getApplicationsUseCase: ref.watch(getApplicationsUseCaseProvider),
        getUpcomingInterviewsUseCase: ref.watch(
          getUpcomingInterviewsUseCaseProvider,
        ),
      );
    });

final class ApplicationsController extends StateNotifier<ApplicationsState> {
  ApplicationsController({
    required GetApplicationsUseCase getApplicationsUseCase,
    required GetUpcomingInterviewsUseCase getUpcomingInterviewsUseCase,
  }) : _getApplicationsUseCase = getApplicationsUseCase,
       _getUpcomingInterviewsUseCase = getUpcomingInterviewsUseCase,
       super(const ApplicationsState());

  final GetApplicationsUseCase _getApplicationsUseCase;
  final GetUpcomingInterviewsUseCase _getUpcomingInterviewsUseCase;

  Future<void> load({ApplicationStage? stage, bool clearStage = false}) async {
    final selectedStage = clearStage ? null : stage ?? state.selectedStage;
    state = state.copyWith(
      isLoading: true,
      clearError: true,
      selectedStage: selectedStage,
      clearStage: clearStage,
    );
    try {
      final result = await _getApplicationsUseCase(stage: selectedStage);
      state = state.copyWith(
        isLoading: false,
        applications: result.applications,
        total: result.total,
      );
    } catch (error) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: _messageFor(error),
      );
    }
  }

  Future<void> loadInterviews() async {
    state = state.copyWith(
      isLoadingInterviews: true,
      clearInterviewsError: true,
    );
    try {
      final interviews = await _getUpcomingInterviewsUseCase();
      state = state.copyWith(
        isLoadingInterviews: false,
        interviews: interviews,
      );
    } catch (error) {
      state = state.copyWith(
        isLoadingInterviews: false,
        interviewsErrorMessage: _messageFor(error),
      );
    }
  }

  String _messageFor(Object error) {
    if (error is ApiException) {
      if (error.statusCode == 401 || error.statusCode == 403) {
        return 'Arizalarni ko‘rish uchun tizimga qayta kiring.';
      }
      if (error.statusCode != null && error.statusCode! >= 500) {
        return 'Serverda vaqtinchalik muammo bor. Keyinroq urinib ko‘ring.';
      }
      return error.message;
    }
    return 'So‘rov bajarilmadi. Internet aloqasini tekshirib ko‘ring.';
  }
}
