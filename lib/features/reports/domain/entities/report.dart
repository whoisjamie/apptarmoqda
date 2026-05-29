import 'report_category.dart';
import 'report_target_type.dart';

final class Report {
  const Report({
    required this.id,
    required this.targetId,
    required this.targetType,
    required this.category,
    required this.status,
    required this.createdAt,
  });

  final String id;
  final String targetId;
  final ReportTargetType targetType;
  final ReportCategory category;
  final String status;
  final String createdAt;
}
