enum CompanyVerificationStatus {
  verified,
  pending,
  unknown;

  String get label {
    return switch (this) {
      CompanyVerificationStatus.verified => 'Tasdiqlangan kompaniya',
      CompanyVerificationStatus.pending => 'Tasdiqlash kutilmoqda',
      CompanyVerificationStatus.unknown => 'Ma’lumot yetarli emas',
    };
  }
}
