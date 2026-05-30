import 'package:flutter/material.dart';

import '../../../../app/localization/app_localizations.dart';
import '../../../../app/theme/app_spacing.dart';
import '../../../../core/widgets/widgets.dart';
import '../../domain/entities/company.dart';

class CompanyInfoSection extends StatelessWidget {
  const CompanyInfoSection({required this.company, super.key});

  final Company company;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(title: 'Kompaniya haqida'),
          const SizedBox(height: AppSpacing.md),
          Text(
            company.description.isEmpty
                ? context.tr('Kompaniya haqida ma’lumot ko‘rsatilmagan.')
                : company.description,
          ),
          if (company.website.isNotEmpty || company.contact.isNotEmpty) ...[
            const SizedBox(height: AppSpacing.lg),
            if (company.website.isNotEmpty)
              _InfoRow(icon: Icons.language_rounded, text: company.website),
            if (company.contact.isNotEmpty)
              _InfoRow(
                icon: Icons.contact_mail_outlined,
                text: company.contact,
              ),
          ],
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.sm),
      child: Row(
        children: [
          Icon(icon, size: 18),
          const SizedBox(width: AppSpacing.sm),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }
}
