import 'package:flutter/material.dart';

class TarmoqdaScaffold extends StatelessWidget {
  const TarmoqdaScaffold({
    required this.body,
    this.title,
    this.bottomNavigationBar,
    this.actions,
    this.showAppBar = true,
    super.key,
  });

  final String? title;
  final Widget body;
  final Widget? bottomNavigationBar;
  final List<Widget>? actions;
  final bool showAppBar;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: showAppBar
          ? AppBar(title: title == null ? null : Text(title!), actions: actions)
          : null,
      body: SafeArea(child: body),
      bottomNavigationBar: bottomNavigationBar,
    );
  }
}
