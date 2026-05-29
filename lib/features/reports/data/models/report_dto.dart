import '../../domain/entities/report.dart';
import '../../domain/entities/report_category.dart';
import '../../domain/entities/report_target_type.dart';

final class ReportDto {
  const ReportDto({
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

  factory ReportDto.fromJson(Object? json) {
    final map = json is Map<String, dynamic> ? json : const <String, dynamic>{};
    return ReportDto(
      id: _string(map['_id'] ?? map['id']),
      targetId: _string(map['targetId']),
      targetType: ReportTargetType.fromApi(map['targetType']),
      category: ReportCategory.fromApi(map['category']),
      status: _string(map['status'], fallback: 'pending'),
      createdAt: _string(map['createdAt']),
    );
  }

  Report toDomain() {
    return Report(
      id: id,
      targetId: targetId,
      targetType: targetType,
      category: category,
      status: status,
      createdAt: createdAt,
    );
  }

  static String _string(Object? value, {String fallback = ''}) {
    final text = value?.toString().trim();
    return text == null || text.isEmpty ? fallback : text;
  }
}
