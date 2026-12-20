import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Sends the system back gesture to [route], the same place the screen's own
/// back arrow goes.
///
/// Routes here replace one another rather than stack, so without this Android's
/// back button finds nothing to pop and closes the app. A null [route] leaves
/// that as it is, for a screen that is the top of the app.
class BackTo extends StatelessWidget {
  const BackTo({super.key, required this.route, required this.child});

  final String? route;
  final Widget child;

  @override
  Widget build(BuildContext context) => PopScope(
        canPop: route == null,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop && route != null) context.go(route!);
        },
        child: child,
      );
}
