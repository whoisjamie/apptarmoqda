import 'package:flutter/material.dart';

import '../../app/theme/app_radius.dart';
import '../../app/theme/app_spacing.dart';
import 'app_card.dart';

/// Pulsing placeholder block shown while content loads.
class AppSkeleton extends StatefulWidget {
  const AppSkeleton({
    this.width = double.infinity,
    this.height = 14,
    this.borderRadius,
    super.key,
  });

  const AppSkeleton.circle({required double size, super.key})
    : width = size,
      height = size,
      borderRadius = const BorderRadius.all(Radius.circular(AppRadius.pill));

  final double width;
  final double height;
  final BorderRadius? borderRadius;

  @override
  State<AppSkeleton> createState() => _AppSkeletonState();
}

class _AppSkeletonState extends State<AppSkeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  )..repeat(reverse: true);

  late final Animation<double> _opacity = Tween<double>(
    begin: 0.45,
    end: 1,
  ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return FadeTransition(
      opacity: _opacity,
      child: Container(
        width: widget.width,
        height: widget.height,
        decoration: BoxDecoration(
          color: colorScheme.surfaceContainerHigh,
          borderRadius: widget.borderRadius ?? AppRadius.circular(AppRadius.sm),
        ),
      ),
    );
  }
}

/// Placeholder that mirrors the [JobCard] layout while job lists load.
class JobCardSkeleton extends StatelessWidget {
  const JobCardSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppSkeleton(
                width: 44,
                height: 44,
                borderRadius: AppRadius.circular(AppRadius.lg),
              ),
              const SizedBox(width: AppSpacing.md),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppSkeleton(width: 180, height: 16),
                    SizedBox(height: AppSpacing.sm),
                    AppSkeleton(width: 120, height: 12),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: AppSpacing.lg),
          const AppSkeleton(width: 150, height: 14),
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              AppSkeleton(
                width: 90,
                height: 28,
                borderRadius: AppRadius.circular(AppRadius.sm),
              ),
              const SizedBox(width: AppSpacing.sm),
              AppSkeleton(
                width: 90,
                height: 28,
                borderRadius: AppRadius.circular(AppRadius.sm),
              ),
              const SizedBox(width: AppSpacing.sm),
              AppSkeleton(
                width: 72,
                height: 28,
                borderRadius: AppRadius.circular(AppRadius.sm),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Placeholder for tile-style rows (conversations, notifications,
/// applications) with a leading avatar and two text lines.
class TileListSkeleton extends StatelessWidget {
  const TileListSkeleton({this.itemCount = 6, super.key});

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var i = 0; i < itemCount; i++) ...[
          const AppCard(
            padding: EdgeInsets.all(AppSpacing.md),
            child: Row(
              children: [
                AppSkeleton.circle(size: 44),
                SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppSkeleton(width: 170, height: 14),
                      SizedBox(height: AppSpacing.sm),
                      AppSkeleton(width: 110, height: 12),
                    ],
                  ),
                ),
              ],
            ),
          ),
          if (i < itemCount - 1) const SizedBox(height: AppSpacing.md),
        ],
      ],
    );
  }
}

/// Vertical list of [JobCardSkeleton] placeholders.
class JobListSkeleton extends StatelessWidget {
  const JobListSkeleton({this.itemCount = 4, super.key});

  final int itemCount;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var i = 0; i < itemCount; i++) ...[
          const JobCardSkeleton(),
          if (i < itemCount - 1) const SizedBox(height: AppSpacing.md),
        ],
      ],
    );
  }
}
