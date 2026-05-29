final class ResumeExperience {
  const ResumeExperience({
    this.id = '',
    this.title = '',
    this.company = '',
    this.location = '',
    this.start,
    this.end,
    this.current = false,
    this.desc = '',
  });

  final String id;
  final String title;
  final String company;
  final String location;
  final int? start;
  final int? end;
  final bool current;
  final String desc;
}
