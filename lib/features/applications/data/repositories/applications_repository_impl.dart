import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/application.dart';
import '../../domain/entities/application_answer.dart';
import '../../domain/entities/application_detail.dart';
import '../../domain/entities/application_stage.dart';
import '../../domain/entities/interview.dart';
import '../../domain/repositories/applications_repository.dart';
import '../datasources/applications_remote_data_source.dart';
import '../models/application_answer_dto.dart';

final applicationsRepositoryProvider = Provider<ApplicationsRepository>((ref) {
  return ApplicationsRepositoryImpl(
    ref.watch(applicationsRemoteDataSourceProvider),
  );
});

final class ApplicationsRepositoryImpl implements ApplicationsRepository {
  const ApplicationsRepositoryImpl(this._remoteDataSource);

  final ApplicationsRemoteDataSource _remoteDataSource;

  @override
  Future<CandidateApplication> applyToJob({
    required String postId,
    required List<ApplicationAnswer> answers,
  }) async {
    final dto = await _remoteDataSource.applyToJob(
      postId: postId,
      answers: answers.map(ApplicationAnswerDto.fromEntity).toList(),
    );
    return dto.toDomain();
  }

  @override
  Future<({List<CandidateApplication> applications, int total})>
  getApplications({
    ApplicationStage? stage,
    int page = 1,
    int limit = 20,
  }) async {
    final response = await _remoteDataSource.getApplications(
      stage: stage,
      page: page,
      limit: limit,
    );
    return (applications: response.toDomainList(), total: response.total);
  }

  @override
  Future<ApplicationDetail> getApplicationDetail(String id) async {
    final detail = await _remoteDataSource.getApplicationDetail(id);
    return detail.toDomain();
  }

  @override
  Future<void> withdrawApplication(String id) {
    return _remoteDataSource.withdrawApplication(id);
  }

  @override
  Future<List<Interview>> getUpcomingInterviews() async {
    final interviews = await _remoteDataSource.getUpcomingInterviews();
    return interviews.map((interview) => interview.toDomain()).toList();
  }
}
