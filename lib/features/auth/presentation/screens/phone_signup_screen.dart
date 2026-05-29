import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/route_names.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/widgets.dart';
import '../controllers/auth_controller.dart';
import 'auth_screen_helpers.dart';

class PhoneSignupScreen extends ConsumerStatefulWidget {
  const PhoneSignupScreen({super.key});

  @override
  ConsumerState<PhoneSignupScreen> createState() => _PhoneSignupScreenState();
}

class _PhoneSignupScreenState extends ConsumerState<PhoneSignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authControllerProvider);

    return TarmoqdaScaffold(
      title: 'Ro‘yxatdan o‘tish',
      body: Form(
        key: _formKey,
        child: ListView(
          children: [
            const ScreenHeader(
              title: 'Telefon raqam',
              subtitle: 'Tasdiqlash kodi SMS orqali yuboriladi.',
            ),
            const SizedBox(height: AppSpacing.xl),
            AuthMessageBanner(state: authState),
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  AppPhoneField(
                    controller: _phoneController,
                    textInputAction: TextInputAction.done,
                    validator: (value) => Validators.isUzbekPhone(value ?? '')
                        ? null
                        : 'Telefon raqamni to‘g‘ri kiriting.',
                    onChanged: ref
                        .read(authControllerProvider.notifier)
                        .setPhone,
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  PrimaryButton(
                    label: 'Kod yuborish',
                    isLoading: authState.isLoading,
                    onPressed: () async {
                      if (!_formKey.currentState!.validate()) {
                        return;
                      }
                      final success = await ref
                          .read(authControllerProvider.notifier)
                          .sendSignupOtp(phone: _phoneController.text);
                      if (success && context.mounted) {
                        context.go(RoutePaths.authOtp);
                      }
                    },
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  AppTextButton(
                    label: 'Akkauntingiz bormi? Kirish',
                    onPressed: () => context.go(RoutePaths.signIn),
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
