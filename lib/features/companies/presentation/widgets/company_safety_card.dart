import 'package:flutter/material.dart';

import '../../../../core/widgets/widgets.dart';

class CompanySafetyCard extends StatelessWidget {
  const CompanySafetyCard({super.key});

  @override
  Widget build(BuildContext context) {
    return const AppWarningBanner(
      title: 'Xavfsizlik eslatmasi',
      message:
          'Hech qachon ishga kirish uchun pul to‘lamang va karta ma’lumotlarini begonalarga yubormang.',
    );
  }
}
