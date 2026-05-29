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
  static const home = 'home';
  static const search = 'search';
  static const saved = 'saved';
  static const inbox = 'inbox';
  static const profile = 'profile';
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
  static const home = '/home';
  static const search = '/search';
  static const saved = '/saved';
  static const inbox = '/inbox';
  static const profile = '/profile';

  static String jobDetail(String id) => '/jobs/$id';
}
