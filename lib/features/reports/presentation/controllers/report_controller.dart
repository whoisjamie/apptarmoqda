import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/api/api_exception.dart';
import '../../domain/entities/report_category.dart';
import '../../domain/entities/report_target_type.dart';
import '../../domain/usecases/submit_report_use_case.dart';
import 'report_state.dart';

final reportControllerProvider =
    StateNotifierProvider<ReportController, ReportState>((ref) {
      return ReportController(
        submitReportUseCase: ref.watch(submitReportUseCaseProvider),
      );
    });

final class ReportController extends StateNotifier<ReportState> {
  ReportController({required SubmitReportUseCase submitReportUseCase})
    : _submitReportUseCase = submitReportUseCase,
      super(const ReportState());

  final SubmitReportUseCase _submitReportUseCase;

  Future<bool> submit({
    required String targetId,
    required ReportTargetType targetType,
    required ReportCategory category,
    String? reason,
  }) async {
    if (targetId.trim().isEmpty) {
      state = state.copyWith(errorMessage: 'Hisobot obyekti topilmadi.');
      return false;
    }
    state = state.copyWith(isSubmitting: true, clearError: true);
    try {
      await _submitReportUseCase(
        targetId: targetId,
        targetType: targetType,
        category: category,
        reason: reason,
      );
      state = state.copyWith(isSubmitting: false);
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
      if (error.statusCode == 401) {
        return 'Hisobot yuborish uchun tizimga kiring.';
      }
      if (error.statusCode != null && error.statusCode! >= 500) {
        return 'Serverda vaqtinchalik muammo bor. Keyinroq urinib ko‘ring.';
      }
      return error.message;
    }
    return 'Hisobot yuborilmadi. Internet aloqasini tekshiring.';
  }
}
