import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/reports_repository_impl.dart';
import '../entities/report_category.dart';
import '../entities/report_target_type.dart';
import '../repositories/reports_repository.dart';

final submitReportUseCaseProvider = Provider<SubmitReportUseCase>((ref) {
  return SubmitReportUseCase(ref.watch(reportsRepositoryProvider));
});

final class SubmitReportUseCase {
  const SubmitReportUseCase(this._repository);

  final ReportsRepository _repository;

  Future<void> call({
    required String targetId,
    required ReportTargetType targetType,
    required ReportCategory category,
    String? reason,
  }) {
    return _repository.submitReport(
      targetId: targetId,
      targetType: targetType,
      category: category,
      reason: reason,
    );
  }
}
