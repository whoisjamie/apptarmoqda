import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/api/api_exception.dart';
import '../../domain/usecases/get_application_detail_use_case.dart';
import '../../domain/usecases/withdraw_application_use_case.dart';
import 'application_detail_state.dart';

final applicationDetailControllerProvider = StateNotifierProvider.autoDispose
    .family<ApplicationDetailController, ApplicationDetailState, String>((
      ref,
      id,
    ) {
      return ApplicationDetailController(
        id: id,
        getApplicationDetailUseCase: ref.watch(
          getApplicationDetailUseCaseProvider,
        ),
        withdrawApplicationUseCase: ref.watch(
          withdrawApplicationUseCaseProvider,
        ),
      )..load();
    });

final class ApplicationDetailController
    extends StateNotifier<ApplicationDetailState> {
  ApplicationDetailController({
    required String id,
    required GetApplicationDetailUseCase getApplicationDetailUseCase,
    required WithdrawApplicationUseCase withdrawApplicationUseCase,
  }) : _id = id,
       _getApplicationDetailUseCase = getApplicationDetailUseCase,
       _withdrawApplicationUseCase = withdrawApplicationUseCase,
       super(const ApplicationDetailState());

  final String _id;
  final GetApplicationDetailUseCase _getApplicationDetailUseCase;
  final WithdrawApplicationUseCase _withdrawApplicationUseCase;

  Future<void> load() async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final detail = await _getApplicationDetailUseCase(_id);
      state = state.copyWith(isLoading: false, detail: detail);
    } catch (error) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: _messageFor(error),
      );
    }
  }

  Future<bool> withdraw() async {
    state = state.copyWith(isWithdrawing: true, clearError: true);
    try {
      await _withdrawApplicationUseCase(_id);
      state = state.copyWith(isWithdrawing: false);
      return true;
    } catch (error) {
      state = state.copyWith(
        isWithdrawing: false,
        errorMessage: _messageFor(error),
      );
      return false;
    }
  }

  String _messageFor(Object error) {
    if (error is ApiException) {
      if (error.statusCode == 401 || error.statusCode == 403) {
        return 'Arizani ko‘rish uchun tizimga qayta kiring.';
      }
      if (error.statusCode != null && error.statusCode! >= 500) {
        return 'Serverda vaqtinchalik muammo bor. Keyinroq urinib ko‘ring.';
      }
      return error.message;
    }
    return 'So‘rov bajarilmadi. Internet aloqasini tekshirib ko‘ring.';
  }
}
