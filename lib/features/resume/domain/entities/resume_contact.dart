final class ResumeContact {
  const ResumeContact({
    this.web = '',
    this.linkedin = '',
    this.telegram = '',
    this.github = '',
    this.x = '',
    this.ig = '',
    this.phone = '',
  });

  final String web;
  final String linkedin;
  final String telegram;
  final String github;
  final String x;
  final String ig;
  final String phone;

  bool get hasPrimaryContact {
    return phone.trim().isNotEmpty || telegram.trim().isNotEmpty;
  }
}
