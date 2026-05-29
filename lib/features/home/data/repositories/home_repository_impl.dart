import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../jobs/domain/entities/job.dart';
import '../../domain/entities/home_dashboard.dart';
import '../../domain/repositories/home_repository.dart';
import '../datasources/home_remote_data_source.dart';

final homeRepositoryProvider = Provider<HomeRepository>((ref) {
  return HomeRepositoryImpl(ref.watch(homeRemoteDataSourceProvider));
});

final class HomeRepositoryImpl implements HomeRepository {
  const HomeRepositoryImpl(this._remoteDataSource);

  final HomeRemoteDataSource _remoteDataSource;

  @override
  Future<HomeDashboard> getDashboard() async {
    final dashboard = await _remoteDataSource.getDashboard();
    return dashboard.toDomain();
  }

  @override
  Future<List<Job>> getRecommendedJobs({int limit = 20}) async {
    final jobs = await _remoteDataSource.getRecommendedJobs(limit: limit);
    return jobs.map((job) => job.toDomain()).toList();
  }
}
