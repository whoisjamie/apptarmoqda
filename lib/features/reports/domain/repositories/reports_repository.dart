import '../entities/report.dart';
import '../entities/report_category.dart';
import '../entities/report_target_type.dart';

abstract interface class ReportsRepository {
  Future<void> submitReport({
    required String targetId,
    required ReportTargetType targetType,
    required ReportCategory category,
    String? reason,
  });

  Future<List<Report>> getMyReports();
}
