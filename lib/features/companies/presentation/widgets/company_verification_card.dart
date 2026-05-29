import 'package:flutter/material.dart';

import '../../../../core/widgets/widgets.dart';
import '../../domain/entities/company.dart';

class CompanyVerificationCard extends StatelessWidget {
  const CompanyVerificationCard({required this.company, super.key});

  final Company company;

  @override
  Widget build(BuildContext context) {
    if (company.isVerified) {
      return const AppInfoBanner(
        title: 'Tasdiqlangan kompaniya',
        message: 'Bu kompaniya TARMOQDA tomonidan tekshiruvdan o‘tgan.',
      );
    }

    return const AppWarningBanner(
      title: 'Ehtiyot bo‘ling',
      message:
          'Kompaniya tasdiqlanmagan bo‘lsa, pul to‘lash yoki maxfiy ma’lumot yuborishdan saqlaning.',
    );
  }
}
