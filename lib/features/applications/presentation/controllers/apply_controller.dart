import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/api/api_exception.dart';
import '../../../jobs/domain/usecases/get_job_detail_use_case.dart';
import '../../domain/entities/application_answer.dart';
import '../../domain/usecases/apply_to_job_use_case.dart';
import 'apply_state.dart';

final applyControllerProvider = StateNotifierProvider.autoDispose
    .family<ApplyController, ApplyState, String>((ref, postId) {
      return ApplyController(
        postId: postId,
        getJobDetailUseCase: ref.watch(getJobDetailUseCaseProvider),
        applyToJobUseCase: ref.watch(applyToJobUseCaseProvider),
      )..loadJob();
    });

final class ApplyController extends StateNotifier<ApplyState> {
  ApplyController({
    required String postId,
    required GetJobDetailUseCase getJobDetailUseCase,
    required ApplyToJobUseCase applyToJobUseCase,
  }) : _postId = postId,
       _getJobDetailUseCase = getJobDetailUseCase,
       _applyToJobUseCase = applyToJobUseCase,
       super(const ApplyState());

  final String _postId;
  final GetJobDetailUseCase _getJobDetailUseCase;
  final ApplyToJobUseCase _applyToJobUseCase;

  Future<void> loadJob() async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final job = await _getJobDetailUseCase(_postId);
      state = state.copyWith(isLoading: false, job: job);
    } catch (error) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: _messageFor(error),
      );
    }
  }

  Future<bool> submit(List<ApplicationAnswer> answers) async {
    state = state.copyWith(isSubmitting: true, clearError: true);
    try {
      final application = await _applyToJobUseCase(
        postId: _postId,
        answers: answers
            .where((answer) => answer.answer.trim().isNotEmpty)
            .toList(),
      );
      state = state.copyWith(
        isSubmitting: false,
        submittedApplication: application,
      );
      return true;
    } catch (error) {
      state = state.copyWith(
        isSubmitting: false,
        errorMessage: _messageFor(error),
      );
      return false;
    }
  }

  String _messageFor(Object error) {
    if (error is ApiException) {
      if (error.statusCode == 401 || error.statusCode == 403) {
        return 'Ariza yuborish uchun tizimga qayta kiring.';
      }
      if (error.statusCode == 409) {
        return 'Bu vakansiyaga ariza allaqachon yuborilgan.';
      }
      if (error.statusCode != null && error.statusCode! >= 500) {
        return 'Serverda vaqtinchalik muammo bor. Keyinroq urinib ko‘ring.';
      }
      return error.message;
    }
    return 'So‘rov bajarilmadi. Internet aloqasini tekshirib ko‘ring.';
  }
}
