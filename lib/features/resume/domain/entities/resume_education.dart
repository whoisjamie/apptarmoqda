final class ResumeEducation {
  const ResumeEducation({
    this.id = '',
    this.school = '',
    this.degree = '',
    this.field = '',
    this.start,
    this.end,
    this.grade = '',
    this.desc = '',
  });

  final String id;
  final String school;
  final String degree;
  final String field;
  final int? start;
  final int? end;
  final String grade;
  final String desc;
}
