import 'package:flutter/cupertino.dart';

/// Presents a widget as a full-screen iOS-style modal sheet.
/// The background (AppShell) scales down as the sheet slides up.
Future<T?> showIOSModal<T>({
  required BuildContext context,
  required WidgetBuilder builder,
}) {
  return Navigator.of(context, rootNavigator: true).push<T>(
    _IOSModalRoute<T>(builder: builder),
  );
}

class _IOSModalRoute<T> extends PageRouteBuilder<T> {
  _IOSModalRoute({required WidgetBuilder builder})
      : super(
          opaque: false,
          barrierDismissible: true,
          barrierColor: const Color(0x70000000),
          transitionDuration: const Duration(milliseconds: 420),
          reverseTransitionDuration: const Duration(milliseconds: 340),
          pageBuilder: (context, animation, secondaryAnimation) =>
              builder(context),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return SlideTransition(
              position: Tween<Offset>(
                begin: const Offset(0, 1),
                end: Offset.zero,
              ).animate(CurvedAnimation(
                parent: animation,
                curve: Curves.easeInOutCubic,
                reverseCurve: Curves.easeInCubic,
              )),
              child: child,
            );
          },
        );
}
