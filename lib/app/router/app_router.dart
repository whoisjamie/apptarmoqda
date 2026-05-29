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
import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/jobs/presentation/screens/job_detail_screen.dart';
import '../../features/jobs/presentation/screens/search_screen.dart';
import '../../features/messaging/presentation/inbox_screen.dart';
import '../../features/saved_jobs/presentation/screens/saved_jobs_screen.dart';
import '../../features/settings/presentation/profile_screen.dart';
import '../../features/shell/presentation/shell_screen.dart';
import 'route_names.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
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
        body: AppErrorView(message: 'This page could not be found.'),
      );
    },
  );
});
