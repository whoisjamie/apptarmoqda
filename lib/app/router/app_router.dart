import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/widgets/app_error_view.dart';
import '../../features/auth/presentation/screens/auth_entry_screen.dart';
import '../../features/auth/presentation/screens/create_account_screen.dart';
import '../../features/auth/presentation/screens/forgot_otp_screen.dart';
import '../../features/auth/presentation/screens/forgot_phone_screen.dart';
import '../../features/auth/presentation/screens/forgot_reset_screen.dart';
import '../../features/auth/presentation/screens/otp_verify_screen.dart';
import '../../features/auth/presentation/screens/phone_signup_screen.dart';
import '../../features/auth/presentation/screens/sign_in_screen.dart';
import '../../features/auth/presentation/splash_screen.dart';
import '../../features/auth/presentation/controllers/auth_controller.dart';
import '../../features/auth/presentation/controllers/auth_state.dart';
import '../../features/applications/presentation/screens/application_detail_screen.dart';
import '../../features/applications/presentation/screens/application_success_screen.dart';
import '../../features/applications/presentation/screens/applications_screen.dart';
import '../../features/applications/presentation/screens/apply_screen.dart';
import '../../features/applications/presentation/screens/interviews_screen.dart';
import '../../features/companies/presentation/screens/companies_screen.dart';
import '../../features/companies/presentation/screens/company_profile_screen.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/jobs/presentation/screens/job_detail_screen.dart';
import '../../features/jobs/presentation/screens/search_screen.dart';
import '../../features/messaging/presentation/screens/conversation_screen.dart';
import '../../features/messaging/presentation/screens/inbox_screen.dart';
import '../../features/notifications/presentation/screens/notifications_screen.dart';
import '../../features/resume/presentation/screens/edit_basic_info_screen.dart';
import '../../features/resume/presentation/screens/edit_contact_screen.dart';
import '../../features/resume/presentation/screens/edit_education_screen.dart';
import '../../features/resume/presentation/screens/edit_experience_screen.dart';
import '../../features/resume/presentation/screens/education_list_screen.dart';
import '../../features/resume/presentation/screens/experience_list_screen.dart';
import '../../features/resume/presentation/screens/job_preferences_screen.dart';
import '../../features/resume/presentation/screens/profile_screen.dart';
import '../../features/resume/presentation/screens/resume_upload_screen.dart';
import '../../features/resume/presentation/screens/skills_languages_screen.dart';
import '../../features/reports/presentation/screens/my_reports_screen.dart';
import '../../features/reports/presentation/screens/safety_guide_screen.dart';
import '../../features/saved_jobs/presentation/screens/saved_jobs_screen.dart';
import '../../features/settings/presentation/screens/account_settings_screen.dart';
import '../../features/settings/presentation/screens/help_support_screen.dart';
import '../../features/settings/presentation/screens/language_settings_screen.dart';
import '../../features/settings/presentation/screens/settings_screen.dart';
import '../../features/shell/presentation/shell_screen.dart';
import 'route_names.dart';

final appRouterProvider = Provider<GoRouter>((_) {
  return GoRouter(
    initialLocation: RoutePaths.splash,
    routes: [
      GoRoute(
        path: RoutePaths.splash,
        name: RouteNames.splash,
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: RoutePaths.jobDetailPattern,
        name: RouteNames.jobDetail,
        builder: (context, state) {
          final id = state.pathParameters['id'] ?? '';
          return JobDetailScreen(jobId: id);
        },
      ),
      GoRoute(
        path: RoutePaths.jobApplyPattern,
        name: RouteNames.jobApply,
        builder: (context, state) {
          final id = state.pathParameters['id'] ?? '';
          return _authRoute(ApplyScreen(postId: id));
        },
      ),
      GoRoute(
        path: RoutePaths.applicationSuccessPath,
        name: RouteNames.applicationSuccess,
        builder: (context, state) {
          return ApplicationSuccessScreen(
            applicationId: state.uri.queryParameters['id'],
            jobTitle: state.uri.queryParameters['title'],
            companyName: state.uri.queryParameters['company'],
          );
        },
      ),
      GoRoute(
        path: RoutePaths.applications,
        name: RouteNames.applications,
        builder: (context, state) => const ApplicationsScreen(),
      ),
      GoRoute(
        path: RoutePaths.applicationDetailPattern,
        name: RouteNames.applicationDetail,
        builder: (context, state) {
          final id = state.pathParameters['id'] ?? '';
          return _authRoute(ApplicationDetailScreen(applicationId: id));
        },
      ),
      GoRoute(
        path: RoutePaths.interviews,
        name: RouteNames.interviews,
        builder: (context, state) => const InterviewsScreen(),
      ),
      GoRoute(
        path: RoutePaths.conversationPattern,
        name: RouteNames.conversation,
        builder: (context, state) {
          final id = state.pathParameters['conversationId'] ?? '';
          return ConversationScreen(conversationId: id);
        },
      ),
      GoRoute(
        path: RoutePaths.notifications,
        name: RouteNames.notifications,
        builder: (context, state) => const NotificationsScreen(),
      ),
      GoRoute(
        path: RoutePaths.companies,
        name: RouteNames.companies,
        builder: (context, state) => const CompaniesScreen(),
      ),
      GoRoute(
        path: RoutePaths.companyProfilePattern,
        name: RouteNames.companyProfile,
        builder: (context, state) {
          final id = state.pathParameters['id'] ?? '';
          return CompanyProfileScreen(companyId: id);
        },
      ),
      GoRoute(
        path: RoutePaths.reports,
        name: RouteNames.reports,
        builder: (context, state) => const MyReportsScreen(),
      ),
      GoRoute(
        path: RoutePaths.safety,
        name: RouteNames.safety,
        builder: (context, state) => const SafetyGuideScreen(),
      ),
      GoRoute(
        path: RoutePaths.settings,
        name: RouteNames.settings,
        builder: (context, state) => const SettingsScreen(),
      ),
      GoRoute(
        path: RoutePaths.settingsLanguage,
        name: RouteNames.settingsLanguage,
        builder: (context, state) => const LanguageSettingsScreen(),
      ),
      GoRoute(
        path: RoutePaths.settingsAccount,
        name: RouteNames.settingsAccount,
        builder: (context, state) => const AccountSettingsScreen(),
      ),
      GoRoute(
        path: RoutePaths.settingsHelp,
        name: RouteNames.settingsHelp,
        builder: (context, state) => const HelpSupportScreen(),
      ),
      GoRoute(
        path: RoutePaths.profileEditBasic,
        name: RouteNames.profileEditBasic,
        builder: (context, state) {
          return _resumeRoute(const EditBasicInfoScreen());
        },
      ),
      GoRoute(
        path: RoutePaths.profileContact,
        name: RouteNames.profileContact,
        builder: (context, state) {
          return _resumeRoute(const EditContactScreen());
        },
      ),
      GoRoute(
        path: RoutePaths.profileExperience,
        name: RouteNames.profileExperience,
        builder: (context, state) {
          return _resumeRoute(const ExperienceListScreen());
        },
      ),
      GoRoute(
        path: RoutePaths.profileExperienceEditPath,
        name: RouteNames.profileExperienceEdit,
        builder: (context, state) {
          final index = int.tryParse(state.uri.queryParameters['index'] ?? '');
          return _resumeRoute(EditExperienceScreen(index: index));
        },
      ),
      GoRoute(
        path: RoutePaths.profileEducation,
        name: RouteNames.profileEducation,
        builder: (context, state) {
          return _resumeRoute(const EducationListScreen());
        },
      ),
      GoRoute(
        path: RoutePaths.profileEducationEditPath,
        name: RouteNames.profileEducationEdit,
        builder: (context, state) {
          final index = int.tryParse(state.uri.queryParameters['index'] ?? '');
          return _resumeRoute(EditEducationScreen(index: index));
        },
      ),
      GoRoute(
        path: RoutePaths.profileSkills,
        name: RouteNames.profileSkills,
        builder: (context, state) {
          return _resumeRoute(const SkillsLanguagesScreen());
        },
      ),
      GoRoute(
        path: RoutePaths.profileJobPreferences,
        name: RouteNames.profileJobPreferences,
        builder: (context, state) {
          return _resumeRoute(const JobPreferencesScreen());
        },
      ),
      GoRoute(
        path: RoutePaths.resumeUpload,
        name: RouteNames.resumeUpload,
        builder: (context, state) {
          return _resumeRoute(const ResumeUploadScreen());
        },
      ),
      GoRoute(
        path: RoutePaths.auth,
        name: RouteNames.auth,
        builder: (context, state) => const AuthEntryScreen(),
      ),
      GoRoute(
        path: RoutePaths.authPhone,
        name: RouteNames.authPhone,
        builder: (context, state) => const PhoneSignupScreen(),
      ),
      GoRoute(
        path: RoutePaths.authOtp,
        name: RouteNames.authOtp,
        builder: (context, state) => const OtpVerifyScreen(),
      ),
      GoRoute(
        path: RoutePaths.createAccount,
        name: RouteNames.createAccount,
        builder: (context, state) => const CreateAccountScreen(),
      ),
      GoRoute(
        path: RoutePaths.signIn,
        name: RouteNames.signIn,
        builder: (context, state) => const SignInScreen(),
      ),
      GoRoute(
        path: RoutePaths.forgotPhone,
        name: RouteNames.forgotPhone,
        builder: (context, state) => const ForgotPhoneScreen(),
      ),
      GoRoute(
        path: RoutePaths.forgotOtp,
        name: RouteNames.forgotOtp,
        builder: (context, state) => const ForgotOtpScreen(),
      ),
      GoRoute(
        path: RoutePaths.forgotReset,
        name: RouteNames.forgotReset,
        builder: (context, state) => const ForgotResetScreen(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return ShellScreen(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RoutePaths.home,
                name: RouteNames.home,
                builder: (context, state) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RoutePaths.search,
                name: RouteNames.search,
                builder: (context, state) => const SearchScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RoutePaths.saved,
                name: RouteNames.saved,
                builder: (context, state) => const SavedJobsScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RoutePaths.inbox,
                name: RouteNames.inbox,
                builder: (context, state) => const InboxScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: RoutePaths.profile,
                name: RouteNames.profile,
                builder: (context, state) => const ProfileScreen(),
              ),
            ],
          ),
        ],
      ),
    ],
    errorBuilder: (context, state) {
      return const Scaffold(
        body: AppErrorView(message: 'Bu sahifa topilmadi.'),
      );
    },
  );
});

Widget _resumeRoute(Widget child) {
  return _authRoute(child);
}

Widget _authRoute(Widget child) {
  return _AuthRoute(child: child);
}

class _AuthRoute extends ConsumerWidget {
  const _AuthRoute({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authControllerProvider);
    if (authState.status == AuthStatus.unknown) {
      return const SplashScreen();
    }
    if (!authState.isAuthenticated) {
      return const AuthEntryScreen();
    }
    return child;
  }
}
