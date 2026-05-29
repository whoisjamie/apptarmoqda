import 'package:flutter/material.dart';

import '../../../core/widgets/app_placeholder_view.dart';
import '../../../core/widgets/tarmoqda_scaffold.dart';

class AuthPlaceholderScreen extends StatelessWidget {
  const AuthPlaceholderScreen({
    required this.title,
    required this.message,
    required this.icon,
    super.key,
  });

  const AuthPlaceholderScreen.landing({super.key})
    : title = 'Authentication',
      message = 'Phone authentication routes are ready for the MVP flow.',
      icon = Icons.lock_outline_rounded;

  const AuthPlaceholderScreen.phone({super.key})
    : title = 'Phone signup',
      message = 'Mobile signup OTP request will be connected here.',
      icon = Icons.phone_iphone_rounded;

  const AuthPlaceholderScreen.otp({super.key})
    : title = 'Verify OTP',
      message = 'Mobile OTP verification will be connected here.',
      icon = Icons.password_rounded;

  const AuthPlaceholderScreen.createAccount({super.key})
    : title = 'Create account',
      message = 'Candidate account creation will be connected here.',
      icon = Icons.person_add_alt_rounded;

  const AuthPlaceholderScreen.signIn({super.key})
    : title = 'Sign in',
      message = 'Phone and password sign in will be connected here.',
      icon = Icons.login_rounded;

  const AuthPlaceholderScreen.forgotPhone({super.key})
    : title = 'Recover phone',
      message = 'Forgot password OTP request will be connected here.',
      icon = Icons.phonelink_lock_rounded;

  const AuthPlaceholderScreen.forgotOtp({super.key})
    : title = 'Recovery OTP',
      message = 'Forgot password OTP verification will be connected here.',
      icon = Icons.sms_outlined;

  const AuthPlaceholderScreen.forgotReset({super.key})
    : title = 'Reset password',
      message = 'Password reset will be connected here.',
      icon = Icons.lock_reset_rounded;

  final String title;
  final String message;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return TarmoqdaScaffold(
      title: title,
      body: AppPlaceholderView(title: title, message: message, icon: icon),
    );
  }
}
