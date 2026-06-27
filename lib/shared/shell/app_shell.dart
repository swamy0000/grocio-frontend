import 'package:flutter/material.dart';

import '../../features/cart_dock/presentation/overlay/cart_dock_overlay.dart';

class AppShell extends StatelessWidget {
  const AppShell({
    super.key,
    required this.child,
    this.showCartDock = true,
  });

  final Widget child;
  final bool showCartDock;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        child,

        if (showCartDock)
          const CartDockOverlay(),
      ],
    );
  }
}