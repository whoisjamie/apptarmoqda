import 'package:flutter/material.dart';

import '../../../app/theme/app_spacing.dart';
import '../../../core/widgets/widgets.dart';

enum _AuthPlaceholderKind {
  landing,
  phone,
  otp,
  createAccount,
  signIn,
  forgotPhone,
  forgotOtp,
  forgotReset,
}

class AuthPlaceholderScreen extends StatelessWidget {
  const AuthPlaceholderScreen._({
    required this.title,
    required this.subtitle,
    required _AuthPlaceholderKind kind,
    super.key,
  }) : _kind = kind;

  const AuthPlaceholderScreen.landing({Key? key})
    : this._(
        title: 'TARMOQDA',
        subtitle: 'Nomzodlar uchun ish qidirish ilovasi',
        kind: _AuthPlaceholderKind.landing,
        key: key,
      );

  const AuthPlaceholderScreen.phone({Key? key})
    : this._(
        title: 'Telefon raqam',
        subtitle: 'Ro‘yxatdan o‘tish uchun raqamingizni kiriting.',
        kind: _AuthPlaceholderKind.phone,
        key: key,
      );

  const AuthPlaceholderScreen.otp({Key? key})
    : this._(
        title: 'Kodni tasdiqlash',
        subtitle: 'SMS orqali kelgan 6 xonali kodni kiriting.',
        kind: _AuthPlaceholderKind.otp,
        key: key,
      );

  const AuthPlaceholderScreen.createAccount({Key? key})
    : this._(
        title: 'Profil yaratish',
        subtitle: 'Asosiy ma’lumotlar keyingi bosqichda API bilan ulanadi.',
        kind: _AuthPlaceholderKind.createAccount,
        key: key,
      );

  const AuthPlaceholderScreen.signIn({Key? key})
    : this._(
        title: 'Kirish',
        subtitle: 'Telefon raqam va parol orqali kiring.',
        kind: _AuthPlaceholderKind.signIn,
        key: key,
      );

  const AuthPlaceholderScreen.forgotPhone({Key? key})
    : this._(
        title: 'Parolni tiklash',
        subtitle: 'Tasdiqlash kodi uchun telefon raqamingizni kiriting.',
        kind: _AuthPlaceholderKind.forgotPhone,
        key: key,
      );

  const AuthPlaceholderScreen.forgotOtp({Key? key})
    : this._(
        title: 'Tiklash kodi',
        subtitle: 'Parolni tiklash uchun SMS kodni tasdiqlang.',
        kind: _AuthPlaceholderKind.forgotOtp,
        key: key,
      );

  const AuthPlaceholderScreen.forgotReset({Key? key})
    : this._(
        title: 'Yangi parol',
        subtitle: 'Yangi parol kiritish ekrani shu yerda ulanadi.',
        kind: _AuthPlaceholderKind.forgotReset,
        key: key,
      );

  final String title;
  final String subtitle;
  final _AuthPlaceholderKind _kind;

  @override
  Widget build(BuildContext context) {
    return TarmoqdaScaffold(
      title: _kind == _AuthPlaceholderKind.landing ? null : title,
      showAppBar: _kind != _AuthPlaceholderKind.landing,
      body: ListView(
        children: [
          ScreenHeader(title: title, subtitle: subtitle),
          const SizedBox(height: AppSpacing.xl),
          AppCard(child: _formFor(_kind)),
        ],
      ),
    );
  }

  Widget _formFor(_AuthPlaceholderKind kind) {
    return switch (kind) {
      _AuthPlaceholderKind.landing => const _LandingAuthForm(),
      _AuthPlaceholderKind.phone => const _PhoneAuthForm(
        buttonLabel: 'Kod yuborish',
      ),
      _AuthPlaceholderKind.otp => const _OtpAuthForm(buttonLabel: 'Tasdiqlash'),
      _AuthPlaceholderKind.createAccount => const _CreateAccountForm(),
      _AuthPlaceholderKind.signIn => const _SignInForm(),
      _AuthPlaceholderKind.forgotPhone => const _PhoneAuthForm(
        buttonLabel: 'Tiklash kodini yuborish',
      ),
      _AuthPlaceholderKind.forgotOtp => const _OtpAuthForm(
        buttonLabel: 'Kodni tasdiqlash',
      ),
      _AuthPlaceholderKind.forgotReset => const _ResetPasswordForm(),
    };
  }
}

class _LandingAuthForm extends StatelessWidget {
  const _LandingAuthForm();

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppInfoBanner(
          title: 'MVP auth foundation',
          message: 'Telefon, OTP va parol ekranlari UI darajasida tayyor.',
        ),
        SizedBox(height: AppSpacing.lg),
        PrimaryButton(label: 'Ro‘yxatdan o‘tish', onPressed: _noop),
        SizedBox(height: AppSpacing.sm),
        SecondaryButton(label: 'Kirish', onPressed: _noop),
      ],
    );
  }

  static void _noop() {}
}

class _PhoneAuthForm extends StatelessWidget {
  const _PhoneAuthForm({required this.buttonLabel});

  final String buttonLabel;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const AppPhoneField(),
        const SizedBox(height: AppSpacing.lg),
        PrimaryButton(label: buttonLabel, onPressed: _noop),
        const SizedBox(height: AppSpacing.sm),
        const AppTextButton(label: 'Boshqa usul tanlash', onPressed: _noop),
      ],
    );
  }

  static void _noop() {}
}

class _OtpAuthForm extends StatelessWidget {
  const _OtpAuthForm({required this.buttonLabel});

  final String buttonLabel;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const AppOtpField(),
        const SizedBox(height: AppSpacing.lg),
        PrimaryButton(label: buttonLabel, onPressed: _noop),
        const SizedBox(height: AppSpacing.sm),
        const AppTextButton(label: 'Kodni qayta yuborish', onPressed: _noop),
      ],
    );
  }

  static void _noop() {}
}

class _CreateAccountForm extends StatelessWidget {
  const _CreateAccountForm();

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppTextField(label: 'Ism', prefixIcon: Icons.person_outline_rounded),
        SizedBox(height: AppSpacing.md),
        AppTextField(
          label: 'Username',
          prefixIcon: Icons.alternate_email_rounded,
        ),
        SizedBox(height: AppSpacing.md),
        AppPasswordField(label: 'Parol yarating'),
        SizedBox(height: AppSpacing.lg),
        PrimaryButton(label: 'Profil yaratish', onPressed: _noop),
      ],
    );
  }

  static void _noop() {}
}

class _SignInForm extends StatelessWidget {
  const _SignInForm();

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppPhoneField(),
        SizedBox(height: AppSpacing.md),
        AppPasswordField(),
        SizedBox(height: AppSpacing.lg),
        PrimaryButton(label: 'Kirish', onPressed: _noop),
        SizedBox(height: AppSpacing.sm),
        AppTextButton(label: 'Parolni unutdingizmi?', onPressed: _noop),
      ],
    );
  }

  static void _noop() {}
}

class _ResetPasswordForm extends StatelessWidget {
  const _ResetPasswordForm();

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AppPasswordField(label: 'Yangi parol'),
        SizedBox(height: AppSpacing.md),
        AppPasswordField(label: 'Parolni takrorlang'),
        SizedBox(height: AppSpacing.lg),
        PrimaryButton(label: 'Parolni yangilash', onPressed: _noop),
      ],
    );
  }

  static void _noop() {}
}
