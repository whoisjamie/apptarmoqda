import 'package:flutter/material.dart';

import '../../app/theme/app_radius.dart';

/// Company logo loaded from the network, falling back to a letter avatar
/// while loading or when no logo is available.
class CompanyAvatar extends StatelessWidget {
  const CompanyAvatar({
    required this.name,
    this.logoUrl,
    this.size = 44,
    this.heroTag,
    super.key,
  });

  final String name;
  final String? logoUrl;
  final double size;
  final Object? heroTag;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final url = logoUrl?.trim() ?? '';

    Widget avatar = Container(
      width: size,
      height: size,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: colorScheme.primaryContainer,
        borderRadius: AppRadius.circular(AppRadius.lg),
      ),
      child: url.isEmpty
          ? _LetterFallback(name: name, size: size)
          : Image.network(
              url,
              fit: BoxFit.cover,
              gaplessPlayback: true,
              errorBuilder: (context, error, stackTrace) =>
                  _LetterFallback(name: name, size: size),
            ),
    );

    final tag = heroTag;
    if (tag != null) {
      avatar = Hero(
        tag: tag,
        child: Material(type: MaterialType.transparency, child: avatar),
      );
    }
    return avatar;
  }
}

class _LetterFallback extends StatelessWidget {
  const _LetterFallback({required this.name, required this.size});

  final String name;
  final double size;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Center(
      child: Text(
        name.isEmpty ? '?' : name.characters.first.toUpperCase(),
        style: TextStyle(
          color: colorScheme.onPrimaryContainer,
          fontSize: size * 0.45,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
