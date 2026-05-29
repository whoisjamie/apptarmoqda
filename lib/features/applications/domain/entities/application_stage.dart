enum ApplicationStage { applied, screening, interview, offer, hired, rejected }

extension ApplicationStageX on ApplicationStage {
  String get value => switch (this) {
    ApplicationStage.applied => 'applied',
    ApplicationStage.screening => 'screening',
    ApplicationStage.interview => 'interview',
    ApplicationStage.offer => 'offer',
    ApplicationStage.hired => 'hired',
    ApplicationStage.rejected => 'rejected',
  };

  String get label => switch (this) {
    ApplicationStage.applied => 'Yuborilgan',
    ApplicationStage.screening => 'Ko‘rib chiqilmoqda',
    ApplicationStage.interview => 'Suhbat',
    ApplicationStage.offer => 'Taklif',
    ApplicationStage.hired => 'Ishga qabul',
    ApplicationStage.rejected => 'Rad etilgan',
  };

  bool get isTerminal {
    return this == ApplicationStage.hired || this == ApplicationStage.rejected;
  }
}

ApplicationStage applicationStageFromString(Object? value) {
  final normalized = value?.toString().trim().toLowerCase();
  return ApplicationStage.values.firstWhere(
    (stage) => stage.value == normalized,
    orElse: () => ApplicationStage.applied,
  );
}
