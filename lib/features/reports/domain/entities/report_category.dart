enum ReportCategory {
  spam(1, 'Spam'),
  scam(2, 'Firibgarlik'),
  inappropriate(3, 'Noo‘rin kontent'),
  duplicate(4, 'Takroriy e’lon'),
  other(5, 'Boshqa');

  const ReportCategory(this.apiValue, this.label);

  final int apiValue;
  final String label;

  static ReportCategory fromApi(Object? value) {
    final number = value is int ? value : int.tryParse(value?.toString() ?? '');
    return ReportCategory.values.firstWhere(
      (category) => category.apiValue == number,
      orElse: () => ReportCategory.other,
    );
  }
}
