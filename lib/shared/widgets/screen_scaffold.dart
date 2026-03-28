import 'package:flutter/cupertino.dart';

import '../../core/theme/app_colors.dart';

class ScreenScaffold extends StatelessWidget {
  const ScreenScaffold({
    required this.title,
    required this.child,
    this.trailing,
    this.previousPageTitle,
    super.key,
  });

  final String title;
  final Widget child;
  final Widget? trailing;
  final String? previousPageTitle;

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: AppColors.background,
      navigationBar: CupertinoNavigationBar(
        backgroundColor: AppColors.background.withOpacity(0.92),
        border: Border(
          bottom: BorderSide(color: AppColors.panelStroke, width: 0.5),
        ),
        middle: Text(title),
        trailing: trailing,
        previousPageTitle: previousPageTitle,
      ),
      child: SafeArea(
        top: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          child: child,
        ),
      ),
    );
  }
}
