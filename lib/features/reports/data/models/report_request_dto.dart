import '../../domain/entities/report_category.dart';
import '../../domain/entities/report_target_type.dart';

final class ReportRequestDto {
  const ReportRequestDto({
    required this.targetId,
    required this.targetType,
    required this.category,
    this.reason,
  });

  final String targetId;
  final ReportTargetType targetType;
  final ReportCategory category;
  final String? reason;

  Map<String, dynamic> toJson() {
    return {
      'targetId': targetId,
      'targetType': targetType.apiValue,
      'category': category.apiValue,
      if (reason != null && reason!.trim().isNotEmpty) 'reason': reason!.trim(),
    };
  }
}
