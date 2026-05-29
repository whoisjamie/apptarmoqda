abstract final class ApiEndpoints {
  static const auth = AuthEndpoints();
  static const profile = ProfileEndpoints();
  static const jobs = JobEndpoints();
  static const applications = ApplicationEndpoints();
  static const resume = ResumeEndpoints();
  static const messaging = MessagingEndpoints();
  static const notifications = NotificationEndpoints();
  static const interviews = InterviewEndpoints();
  static const uploads = UploadEndpoints();
  static const companies = CompanyEndpoints();
  static const reports = ReportEndpoints();
}

final class AuthEndpoints {
  const AuthEndpoints();

  static const _base = '/client/auth';

  String get mobileSignupOtp => '$_base/mobile/signup/otp';
  String get mobileSignupVerify => '$_base/mobile/signup/verify';
  String get mobileSignupCreate => '$_base/mobile/signup/create';
  String get mobileSignin => '$_base/mobile/signin';
  String get mobileForgotPasswordOtp => '$_base/mobile/forgot/otp';
  String get mobileForgotPasswordVerify => '$_base/mobile/forgot/verify';
  String get mobileForgotPasswordReset => '$_base/mobile/forgot/reset';
  String usernameAvailability(String username) =>
      '$_base/check/username/$username';
  String phoneAvailability(String phone) => '$_base/check/phone/$phone';
  String get signOut => '$_base/signout';
  String get resendOtp => '$_base/resend-otp';
}

final class ProfileEndpoints {
  const ProfileEndpoints();

  String get me => '/client/me';
  String get dashboard => '/client/dashboard';
}

final class JobEndpoints {
  const JobEndpoints();

  String get recommended => '/client/jobs/recommended';
  String get openSearch => '/open/jobs/search';
  String details(String id) => '/open/jobs/$id';
  String save(String id) => '/client/jobs/$id/save';
  String get saved => '/client/jobs/saved';
}

final class ApplicationEndpoints {
  const ApplicationEndpoints();

  String get list => '/client/applications';
  String apply(String postId) => '/client/applications/$postId';
  String details(String id) => '/client/applications/$id';
  String withdraw(String id) => '/client/applications/$id';
}

final class ResumeEndpoints {
  const ResumeEndpoints();

  String get me => '/resume/me';
  String get basics => '/resume/basics';
  String get contact => '/resume/contact';
  String get experience => '/resume/experience';
  String deleteExperience(int index) => '/resume/experience/$index';
  String get education => '/resume/education';
  String deleteEducation(int index) => '/resume/education/$index';
  String get skills => '/resume/skills';
  String get jobPreferences => '/resume/jobpref';
}

final class MessagingEndpoints {
  const MessagingEndpoints();

  String get polling => '/messaging';
  String get list => '/messaging/list';
  String send(String conversationId) => '/messaging/send/$conversationId';
  String markRead(String conversationId) => '/messaging/read/$conversationId';
  String archive(String conversationId) => '/messaging/archive/$conversationId';
}

final class NotificationEndpoints {
  const NotificationEndpoints();

  String get list => '/notification';
  String get markRead => '/notification/read';
  String get deleteOne => '/notification/one';
  String get deleteMultiple => '/notification/multiple';
}

final class InterviewEndpoints {
  const InterviewEndpoints();

  String get mine => '/interview/mine';
}

final class UploadEndpoints {
  const UploadEndpoints();

  String get avatar => '/upload/image/avatar';
  String get resume => '/upload/resume';
}

final class CompanyEndpoints {
  const CompanyEndpoints();

  String get search => '/open/biz/search';
  String profile(String id) => '/open/biz/$id';
  String jobs(String id) => '/open/biz/$id/jobs';
}

final class ReportEndpoints {
  const ReportEndpoints();

  String get publicReport => '/open/report';
  String get submit => '/moderation/report';
  String get mine => '/moderation/reports';
}
