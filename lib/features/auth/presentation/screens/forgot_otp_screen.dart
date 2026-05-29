import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/route_names.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/widgets.dart';
import '../controllers/auth_controller.dart';
import 'auth_screen_helpers.dart';

class ForgotOtpScreen extends ConsumerStatefulWidget {
  const ForgotOtpScreen({super.key});

  @override
  ConsumerState<ForgotOtpScreen> createState() => _ForgotOtpScreenState();
}

class _ForgotOtpScreenState extends ConsumerState<ForgotOtpScreen> {
  final _formKey = GlobalKey<FormState>();
  final _otpController = TextEditingController();

  @override
  void dispose() {
    _otpController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authControllerProvider);

    return TarmoqdaScaffold(
      title: 'Tiklash kodi',
      body: Form(
        key: _formKey,
        child: ListView(
          children: [
            ScreenHeader(
              title: 'SMS kod',
              subtitle:
                  '${authState.phone} raqamiga yuborilgan kodni kiriting.',
            ),
            const SizedBox(height: AppSpacing.xl),
            AuthMessageBanner(state: authState),
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  AppOtpField(
                    controller: _otpController,
                    validator: (value) => Validators.isOtp(value ?? '')
                        ? null
                        : '6 xonali kodni kiriting.',
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  PrimaryButton(
                    label: 'Kodni tasdiqlash',
                    isLoading: authState.isLoading,
                    onPressed: () async {
                      if (!_formKey.currentState!.validate()) {
                        return;
                      }
                      final success = await ref
                          .read(authControllerProvider.notifier)
                          .verifyForgotOtp(otp: _otpController.text);
                      if (success && context.mounted) {
                        context.go(RoutePaths.forgotReset);
                      }
                    },
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  AppTextButton(
                    label: 'Kodni qayta yuborish',
                    onPressed: authState.isLoading
                        ? null
                        : () => ref
                              .read(authControllerProvider.notifier)
                              .sendForgotOtp(phone: authState.phone),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
