import 'job.dart';

final class JobSearchResult {
  const JobSearchResult({
    required this.jobs,
    required this.total,
    required this.page,
    required this.pages,
  });

  final List<Job> jobs;
  final int total;
  final int page;
  final int pages;
}
