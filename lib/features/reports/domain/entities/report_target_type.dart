enum ReportTargetType {
  post(1, 'Vakansiya'),
  conversation(2, 'Suhbat'),
  client(3, 'Foydalanuvchi'),
  business(4, 'Kompaniya');

  const ReportTargetType(this.apiValue, this.label);

  final int apiValue;
  final String label;

  static ReportTargetType fromApi(Object? value) {
    final number = value is int ? value : int.tryParse(value?.toString() ?? '');
    return ReportTargetType.values.firstWhere(
      (type) => type.apiValue == number,
      orElse: () => ReportTargetType.post,
    );
  }
}
