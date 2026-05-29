import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/route_names.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/widgets.dart';
import '../controllers/auth_controller.dart';
import 'auth_screen_helpers.dart';

class ForgotResetScreen extends ConsumerStatefulWidget {
  const ForgotResetScreen({super.key});

  @override
  ConsumerState<ForgotResetScreen> createState() => _ForgotResetScreenState();
}

class _ForgotResetScreenState extends ConsumerState<ForgotResetScreen> {
  final _formKey = GlobalKey<FormState>();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authControllerProvider);

    return TarmoqdaScaffold(
      title: 'Yangi parol',
      body: Form(
        key: _formKey,
        child: ListView(
          children: [
            const ScreenHeader(
              title: 'Parolni yangilash',
              subtitle: 'Yangi parol kamida 8 ta belgidan iborat bo‘lsin.',
            ),
            const SizedBox(height: AppSpacing.xl),
            AuthMessageBanner(state: authState),
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  AppPasswordField(
                    controller: _passwordController,
                    label: 'Yangi parol',
                    textInputAction: TextInputAction.next,
                    validator: (value) =>
                        Validators.isStrongEnoughPassword(value ?? '')
                        ? null
                        : 'Parol kamida 8 ta belgi bo‘lsin.',
                  ),
                  const SizedBox(height: AppSpacing.md),
                  AppPasswordField(
                    controller: _confirmPasswordController,
                    label: 'Parolni takrorlang',
                    textInputAction: TextInputAction.done,
                    validator: (value) =>
                        Validators.isPasswordConfirmation(
                          _passwordController.text,
                          value ?? '',
                        )
                        ? null
                        : 'Parollar mos emas.',
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  PrimaryButton(
                    label: 'Parolni yangilash',
                    isLoading: authState.isLoading,
                    onPressed: () async {
                      if (!_formKey.currentState!.validate()) {
                        return;
                      }
                      final success = await ref
                          .read(authControllerProvider.notifier)
                          .resetPassword(
                            password: _passwordController.text,
                            confirmation: _confirmPasswordController.text,
                          );
                      if (success && context.mounted) {
                        context.go(RoutePaths.signIn);
                      }
                    },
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
