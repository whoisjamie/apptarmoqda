import 'package:flutter/material.dart';

import '../../app/theme/app_radius.dart';

class AppStateIcon extends StatelessWidget {
  const AppStateIcon({
    required this.icon,
    required this.foregroundColor,
    required this.backgroundColor,
    this.size = 88,
    super.key,
  });

  final IconData icon;
  final Color foregroundColor;
  final Color backgroundColor;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: AppRadius.circular(AppRadius.xl),
      ),
      child: Icon(icon, size: size * 0.5, color: foregroundColor),
    );
  }
}
