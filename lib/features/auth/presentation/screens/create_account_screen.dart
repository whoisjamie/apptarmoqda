import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/localization/app_localizations.dart';
import '../../../../app/router/route_names.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/widgets.dart';
import '../controllers/auth_controller.dart';
import 'auth_screen_helpers.dart';

class CreateAccountScreen extends ConsumerStatefulWidget {
  const CreateAccountScreen({super.key});

  @override
  ConsumerState<CreateAccountScreen> createState() =>
      _CreateAccountScreenState();
}

class _CreateAccountScreenState extends ConsumerState<CreateAccountScreen> {
  final _formKey = GlobalKey<FormState>();
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authControllerProvider);

    return TarmoqdaScaffold(
      title: 'Profil yaratish',
      body: Form(
        key: _formKey,
        child: ListView(
          children: [
            const ScreenHeader(
              title: 'Akkaunt ma’lumotlari',
              subtitle:
                  'Username va parol keyingi kirishlar uchun ishlatiladi.',
            ),
            const SizedBox(height: AppSpacing.xl),
            AuthMessageBanner(state: authState),
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  AppTextField(
                    label: 'Ism',
                    controller: _firstNameController,
                    prefixIcon: Icons.person_outline_rounded,
                    textInputAction: TextInputAction.next,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  AppTextField(
                    label: 'Familiya',
                    controller: _lastNameController,
                    prefixIcon: Icons.badge_outlined,
                    textInputAction: TextInputAction.next,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  AppTextField(
                    label: 'Username',
                    controller: _usernameController,
                    prefixIcon: Icons.alternate_email_rounded,
                    textInputAction: TextInputAction.next,
                    validator: (value) => Validators.isUsername(value ?? '')
                        ? null
                        : 'Username kamida 3 ta belgi bo‘lsin.',
                    onChanged: (_) => setState(() {}),
                    suffixIcon: AppTextButton(
                      label: 'Tekshirish',
                      onPressed: authState.isLoading
                          ? null
                          : () => ref
                                .read(authControllerProvider.notifier)
                                .checkUsername(_usernameController.text),
                    ),
                  ),
                  if (authState.isUsernameAvailable != null) ...[
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      context.tr(
                        authState.isUsernameAvailable!
                            ? 'Username bo‘sh.'
                            : 'Bu username band yoki noto‘g‘ri.',
                      ),
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: authState.isUsernameAvailable!
                            ? Theme.of(context).colorScheme.primary
                            : Theme.of(context).colorScheme.error,
                      ),
                    ),
                  ],
                  const SizedBox(height: AppSpacing.md),
                  AppPasswordField(
                    controller: _passwordController,
                    label: 'Parol',
                    textInputAction: TextInputAction.done,
                    validator: (value) =>
                        Validators.isStrongEnoughPassword(value ?? '')
                        ? null
                        : 'Parol kamida 8 ta belgi bo‘lsin.',
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  PrimaryButton(
                    label: 'Akkaunt yaratish',
                    isLoading: authState.isLoading,
                    onPressed: () async {
                      if (!_formKey.currentState!.validate()) {
                        return;
                      }
                      final success = await ref
                          .read(authControllerProvider.notifier)
                          .createAccount(
                            username: _usernameController.text,
                            password: _passwordController.text,
                            firstName: _firstNameController.text,
                            lastName: _lastNameController.text,
                          );
                      if (!success || !context.mounted) {
                        return;
                      }
                      if (ref.read(authControllerProvider).isAuthenticated) {
                        context.go(RoutePaths.home);
                      } else {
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
