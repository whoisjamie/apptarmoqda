final class JobSearchQuery {
  const JobSearchQuery({
    this.search,
    this.type,
    this.location,
    this.region,
    this.field,
    this.experienceLevel,
    this.salaryMin,
    this.salaryMax,
    this.page = 1,
    this.limit = 20,
  });

  final String? search;
  final String? type;
  final String? location;
  final int? region;
  final int? field;
  final String? experienceLevel;
  final int? salaryMin;
  final int? salaryMax;
  final int page;
  final int limit;

  bool get hasFilters {
    return type != null ||
        location != null ||
        region != null ||
        field != null ||
        experienceLevel != null ||
        salaryMin != null ||
        salaryMax != null;
  }

  JobSearchQuery copyWith({
    String? search,
    bool clearSearch = false,
    String? type,
    bool clearType = false,
    String? location,
    bool clearLocation = false,
    int? region,
    bool clearRegion = false,
    int? field,
    bool clearField = false,
    String? experienceLevel,
    bool clearExperienceLevel = false,
    int? salaryMin,
    bool clearSalaryMin = false,
    int? salaryMax,
    bool clearSalaryMax = false,
    int? page,
    int? limit,
  }) {
    return JobSearchQuery(
      search: clearSearch ? null : search ?? this.search,
      type: clearType ? null : type ?? this.type,
      location: clearLocation ? null : location ?? this.location,
      region: clearRegion ? null : region ?? this.region,
      field: clearField ? null : field ?? this.field,
      experienceLevel: clearExperienceLevel
          ? null
          : experienceLevel ?? this.experienceLevel,
      salaryMin: clearSalaryMin ? null : salaryMin ?? this.salaryMin,
      salaryMax: clearSalaryMax ? null : salaryMax ?? this.salaryMax,
      page: page ?? this.page,
      limit: limit ?? this.limit,
    );
  }
}
