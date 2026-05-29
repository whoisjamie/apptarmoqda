import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/report.dart';
import '../../domain/entities/report_category.dart';
import '../../domain/entities/report_target_type.dart';
import '../../domain/repositories/reports_repository.dart';
import '../datasources/reports_remote_data_source.dart';
import '../models/report_request_dto.dart';

final reportsRepositoryProvider = Provider<ReportsRepository>((ref) {
  return ReportsRepositoryImpl(ref.watch(reportsRemoteDataSourceProvider));
});

final class ReportsRepositoryImpl implements ReportsRepository {
  const ReportsRepositoryImpl(this._remoteDataSource);

  final ReportsRemoteDataSource _remoteDataSource;

  @override
  Future<void> submitReport({
    required String targetId,
    required ReportTargetType targetType,
    required ReportCategory category,
    String? reason,
  }) {
    return _remoteDataSource.submitReport(
      ReportRequestDto(
        targetId: targetId,
        targetType: targetType,
        category: category,
        reason: reason,
      ),
    );
  }

  @override
  Future<List<Report>> getMyReports() async {
    final response = await _remoteDataSource.getMyReports();
    return response.toDomainList();
  }
}
