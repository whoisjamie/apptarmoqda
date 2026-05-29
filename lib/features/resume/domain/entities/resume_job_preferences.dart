final class ResumeJobPreferences {
  const ResumeJobPreferences({
    this.jobtype = '',
    this.field = '',
    this.location = '',
    this.min,
    this.max,
    this.remote = false,
  });

  final String jobtype;
  final String field;
  final String location;
  final int? min;
  final int? max;
  final bool remote;

  bool get hasAny {
    return jobtype.trim().isNotEmpty ||
        field.trim().isNotEmpty ||
        location.trim().isNotEmpty ||
        min != null ||
        max != null ||
        remote;
  }
}
