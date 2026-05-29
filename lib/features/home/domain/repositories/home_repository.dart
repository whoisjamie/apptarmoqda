import '../../../jobs/domain/entities/job.dart';
import '../entities/home_dashboard.dart';

abstract interface class HomeRepository {
  Future<HomeDashboard> getDashboard();

  Future<List<Job>> getRecommendedJobs({int limit = 20});
}
