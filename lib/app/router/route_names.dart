abstract final class RouteNames {
  static const splash = 'splash';
  static const auth = 'auth';
  static const authPhone = 'authPhone';
  static const authOtp = 'authOtp';
  static const createAccount = 'createAccount';
  static const signIn = 'signIn';
  static const forgotPhone = 'forgotPhone';
  static const forgotOtp = 'forgotOtp';
  static const forgotReset = 'forgotReset';
  static const jobDetail = 'jobDetail';
  static const jobApply = 'jobApply';
  static const applications = 'applications';
  static const applicationDetail = 'applicationDetail';
  static const applicationSuccess = 'applicationSuccess';
  static const interviews = 'interviews';
  static const home = 'home';
  static const search = 'search';
  static const saved = 'saved';
  static const inbox = 'inbox';
  static const conversation = 'conversation';
  static const notifications = 'notifications';
  static const companies = 'companies';
  static const companyProfile = 'companyProfile';
  static const reports = 'reports';
  static const safety = 'safety';
  static const settings = 'settings';
  static const settingsLanguage = 'settingsLanguage';
  static const settingsAccount = 'settingsAccount';
  static const settingsHelp = 'settingsHelp';
  static const profile = 'profile';
  static const profileEditBasic = 'profileEditBasic';
  static const profileContact = 'profileContact';
  static const profileExperience = 'profileExperience';
  static const profileExperienceEdit = 'profileExperienceEdit';
  static const profileEducation = 'profileEducation';
  static const profileEducationEdit = 'profileEducationEdit';
  static const profileSkills = 'profileSkills';
  static const profileJobPreferences = 'profileJobPreferences';
  static const resumeUpload = 'resumeUpload';
}

abstract final class RoutePaths {
  static const splash = '/splash';
  static const auth = '/auth';
  static const authPhone = '/auth/phone';
  static const authOtp = '/auth/otp';
  static const createAccount = '/auth/create-account';
  static const signIn = '/auth/sign-in';
  static const forgotPhone = '/auth/forgot-phone';
  static const forgotOtp = '/auth/forgot-otp';
  static const forgotReset = '/auth/forgot-reset';
  static const jobDetailPattern = '/jobs/:id';
  static const jobApplyPattern = '/jobs/:id/apply';
  static const applications = '/applications';
  static const applicationDetailPattern = '/applications/:id';
  static const applicationSuccessPath = '/applications/success';
  static const interviews = '/interviews';
  static const home = '/home';
  static const search = '/search';
  static const saved = '/saved';
  static const inbox = '/inbox';
  static const conversationPattern = '/inbox/:conversationId';
  static const notifications = '/notifications';
  static const companies = '/companies';
  static const companyProfilePattern = '/companies/:id';
  static const reports = '/reports';
  static const safety = '/safety';
  static const settings = '/settings';
  static const settingsLanguage = '/settings/language';
  static const settingsAccount = '/settings/account';
  static const settingsHelp = '/settings/help';
  static const profile = '/profile';
  static const profileEditBasic = '/profile/edit-basic';
  static const profileContact = '/profile/contact';
  static const profileExperience = '/profile/experience';
  static const profileExperienceEditPath = '/profile/experience/edit';
  static const profileEducation = '/profile/education';
  static const profileEducationEditPath = '/profile/education/edit';
  static const profileSkills = '/profile/skills';
  static const profileJobPreferences = '/profile/job-preferences';
  static const resumeUpload = '/profile/resume-upload';

  static String jobDetail(String id) => '/jobs/$id';
  static String jobApply(String id) => '/jobs/$id/apply';
  static String applicationDetail(String id) => '/applications/$id';
  static String conversation(String id) => '/inbox/$id';
  static String company(String id) => '/companies/$id';
  static String applicationSuccess({
    String? id,
    String? title,
    String? company,
  }) {
    final query = Uri(
      queryParameters: {
        if (id != null && id.isNotEmpty) 'id': id,
        if (title != null && title.isNotEmpty) 'title': title,
        if (company != null && company.isNotEmpty) 'company': company,
      },
    ).query;
    return query.isEmpty
        ? applicationSuccessPath
        : '$applicationSuccessPath?$query';
  }

  static String profileExperienceEdit({int? index}) {
    return index == null
        ? profileExperienceEditPath
        : '$profileExperienceEditPath?index=$index';
  }

  static String profileEducationEdit({int? index}) {
    return index == null
        ? profileEducationEditPath
        : '$profileEducationEditPath?index=$index';
  }
}
