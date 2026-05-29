final class ResumeBasics {
  const ResumeBasics({
    this.firstname = '',
    this.lastname = '',
    this.headline = '',
    this.field = '',
    this.region = '',
    this.birthday,
    this.address = '',
    this.bio = '',
    this.objective = '',
  });

  final String firstname;
  final String lastname;
  final String headline;
  final String field;
  final String region;
  final int? birthday;
  final String address;
  final String bio;
  final String objective;

  String get fullName {
    final value = '$firstname $lastname'.trim();
    return value.isEmpty ? 'Nom ko‘rsatilmagan' : value;
  }

  bool get hasCoreInfo {
    return firstname.trim().isNotEmpty ||
        lastname.trim().isNotEmpty ||
        headline.trim().isNotEmpty;
  }
}
