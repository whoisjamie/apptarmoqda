import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/repositories/reports_repository_impl.dart';
import '../entities/report.dart';
import '../repositories/reports_repository.dart';

final getMyReportsUseCaseProvider = Provider<GetMyReportsUseCase>((ref) {
  return GetMyReportsUseCase(ref.watch(reportsRepositoryProvider));
});

final class GetMyReportsUseCase {
  const GetMyReportsUseCase(this._repository);

  final ReportsRepository _repository;

  Future<List<Report>> call() {
    return _repository.getMyReports();
  }
}
