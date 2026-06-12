import 'package:flutter/material.dart';

/// TARMOQDA brand mark loaded from `assets/images/logo.png`, falling back
/// to the legacy hub icon when the asset is not bundled.
class BrandLogo extends StatelessWidget {
  const BrandLogo({this.size = 64, super.key});

  static const assetPath = 'assets/images/logo.png';

  final double size;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      assetPath,
      width: size,
      height: size,
      fit: BoxFit.contain,
      errorBuilder: (context, error, stackTrace) {
        return Icon(
          Icons.hub_rounded,
          size: size * 0.82,
          color: Theme.of(context).colorScheme.primary,
        );
      },
    );
  }
}
