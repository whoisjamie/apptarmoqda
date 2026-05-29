import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/route_names.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/widgets.dart';
import '../controllers/auth_controller.dart';
import 'auth_screen_helpers.dart';

class SignInScreen extends ConsumerStatefulWidget {
  const SignInScreen({super.key});

  @override
  ConsumerState<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends ConsumerState<SignInScreen> {
  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authControllerProvider);

    return TarmoqdaScaffold(
      title: 'Kirish',
      body: Form(
        key: _formKey,
        child: ListView(
          children: [
            const ScreenHeader(
              title: 'Tizimga kirish',
              subtitle: 'Telefon raqam va parolingizni kiriting.',
            ),
            const SizedBox(height: AppSpacing.xl),
            AuthMessageBanner(state: authState),
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  AppPhoneField(
                    controller: _phoneController,
                    textInputAction: TextInputAction.next,
                    validator: (value) => Validators.isUzbekPhone(value ?? '')
                        ? null
                        : 'Telefon raqamni to‘g‘ri kiriting.',
                  ),
                  const SizedBox(height: AppSpacing.md),
                  AppPasswordField(
                    controller: _passwordController,
                    textInputAction: TextInputAction.done,
                    validator: (value) =>
                        Validators.isStrongEnoughPassword(value ?? '')
                        ? null
                        : 'Parol kamida 8 ta belgi bo‘lsin.',
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  PrimaryButton(
                    label: 'Kirish',
                    isLoading: authState.isLoading,
                    onPressed: () async {
                      if (!_formKey.currentState!.validate()) {
                        return;
                      }
                      final success = await ref
                          .read(authControllerProvider.notifier)
                          .signIn(
                            phone: _phoneController.text,
                            password: _passwordController.text,
                          );
                      if (success && context.mounted) {
                        context.go(RoutePaths.home);
                      }
                    },
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  AppTextButton(
                    label: 'Parolni unutdingizmi?',
                    onPressed: () => context.go(RoutePaths.forgotPhone),
                  ),
                  AppTextButton(
                    label: 'Yangi akkaunt yaratish',
                    onPressed: () => context.go(RoutePaths.authPhone),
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
