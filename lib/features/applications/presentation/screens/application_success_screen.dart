import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/router/route_names.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/widgets.dart';

class ApplicationSuccessScreen extends StatelessWidget {
  const ApplicationSuccessScreen({
    this.applicationId,
    this.jobTitle,
    this.companyName,
    super.key,
  });

  final String? applicationId;
  final String? jobTitle;
  final String? companyName;

  @override
  Widget build(BuildContext context) {
    final detail = [
      if (jobTitle != null && jobTitle!.isNotEmpty) jobTitle!,
      if (companyName != null && companyName!.isNotEmpty) companyName!,
    ].join(' · ');

    return TarmoqdaScaffold(
      title: 'Ariza yuborildi',
      body: ListView(
        children: [
          AppSuccessState(
            title: 'Ariza yuborildi',
            message: detail.isEmpty
                ? 'Arizangiz muvaffaqiyatli yuborildi.'
                : detail,
          ),
          const SizedBox(height: AppSpacing.lg),
          PrimaryButton(
            label: 'Arizani kuzatish',
            icon: Icons.assignment_outlined,
            onPressed: () => applicationId == null || applicationId!.isEmpty
                ? context.go(RoutePaths.applications)
                : context.go(RoutePaths.applicationDetail(applicationId!)),
          ),
          const SizedBox(height: AppSpacing.sm),
          SecondaryButton(
            label: 'Ish qidirish',
            icon: Icons.search_rounded,
            onPressed: () => context.go(RoutePaths.search),
          ),
        ],
      ),
    );
  }
}
