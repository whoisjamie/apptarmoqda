import 'package:flutter/material.dart';

import '../../app/localization/app_localizations.dart';
import '../../app/theme/app_spacing.dart';

class TarmoqdaScaffold extends StatelessWidget {
  const TarmoqdaScaffold({
    required this.body,
    this.title,
    this.bottomNavigationBar,
    this.actions,
    this.backgroundColor,
    this.localizeTitle = true,
    this.showAppBar = true,
    this.showBackButton,
    this.padding = const EdgeInsets.symmetric(
      horizontal: AppSpacing.screenHorizontal,
      vertical: AppSpacing.screenVertical,
    ),
    super.key,
  });

  final String? title;
  final Widget body;
  final Widget? bottomNavigationBar;
  final List<Widget>? actions;
  final Color? backgroundColor;
  final bool localizeTitle;
  final bool showAppBar;
  final bool? showBackButton;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: showAppBar
          ? AppBar(
              automaticallyImplyLeading: showBackButton ?? true,
              title: title == null
                  ? null
                  : Text(localizeTitle ? context.tr(title!) : title!),
              actions: actions,
            )
          : null,
      body: SafeArea(
        child: padding == null ? body : Padding(padding: padding!, child: body),
      ),
      bottomNavigationBar: bottomNavigationBar,
    );
  }
}
