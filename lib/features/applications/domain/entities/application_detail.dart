import 'application.dart';
import 'application_answer.dart';
import 'interview.dart';

final class ApplicationDetail {
  const ApplicationDetail({
    required this.application,
    this.notes = '',
    this.answers = const [],
    this.interviews = const [],
  });

  final CandidateApplication application;
  final String notes;
  final List<ApplicationAnswer> answers;
  final List<Interview> interviews;
}
