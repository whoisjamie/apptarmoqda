import '../entities/application.dart';
import '../entities/application_answer.dart';
import '../entities/application_detail.dart';
import '../entities/application_stage.dart';
import '../entities/interview.dart';

abstract interface class ApplicationsRepository {
  Future<CandidateApplication> applyToJob({
    required String postId,
    required List<ApplicationAnswer> answers,
  });

  Future<({List<CandidateApplication> applications, int total})>
  getApplications({ApplicationStage? stage, int page = 1, int limit = 20});

  Future<ApplicationDetail> getApplicationDetail(String id);

  Future<void> withdrawApplication(String id);

  Future<List<Interview>> getUpcomingInterviews();
}
