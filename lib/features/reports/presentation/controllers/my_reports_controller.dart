import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/api/api_exception.dart';
import '../../domain/usecases/get_my_reports_use_case.dart';
import 'my_reports_state.dart';

final myReportsControllerProvider =
    StateNotifierProvider<MyReportsController, MyReportsState>((ref) {
      return MyReportsController(
        getMyReportsUseCase: ref.watch(getMyReportsUseCaseProvider),
      );
    });

final class MyReportsController extends StateNotifier<MyReportsState> {
  MyReportsController({required GetMyReportsUseCase getMyReportsUseCase})
    : _getMyReportsUseCase = getMyReportsUseCase,
      super(const MyReportsState());

  final GetMyReportsUseCase _getMyReportsUseCase;

  Future<void> load() async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final reports = await _getMyReportsUseCase();
      state = state.copyWith(isLoading: false, reports: reports);
    } catch (error) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: _messageFor(error),
      );
    }
  }

  String _messageFor(Object error) {
    if (error is ApiException) {
      if (error.statusCode == 401) {
        return 'Hisobotlaringizni ko‘rish uchun tizimga kiring.';
      }
      if (error.statusCode != null && error.statusCode! >= 500) {
        return 'Serverda vaqtinchalik muammo bor. Keyinroq urinib ko‘ring.';
      }
      return error.message;
    }
    return 'Hisobotlar yuklanmadi. Internet aloqasini tekshiring.';
  }
}
