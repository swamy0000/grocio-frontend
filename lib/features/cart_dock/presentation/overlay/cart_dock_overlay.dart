
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../../../app/app_routes.dart';
import '../../../../shared/navigation/navigation_provider.dart';
import '../../../cart/presentation/providers/cart_provider.dart';
import '../providers/cart_dock_provider.dart';
import '../widgets/dynamic_cart_dock.dart';

class CartDockOverlay extends StatelessWidget {
  const CartDockOverlay({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer2<CartProvider, CartDockProvider>(
      builder: (context, cart, dock, _) {
        //--------------------------------------------------
        // Hide when cart empty
        //--------------------------------------------------

        if (cart.itemCount == 0) {
          return const SizedBox.shrink();
        }

        //--------------------------------------------------
        // Sync cart values
        //--------------------------------------------------

        WidgetsBinding.instance.addPostFrameCallback((_) {
          dock.updateCart(
            itemCount: cart.itemCount,
            totalAmount: cart.totalAmount,
          );
        });

        final screen = MediaQuery.of(context).size;

        return AnimatedPositioned(
          duration: dock.dragging
              ? Duration.zero
              : const Duration(milliseconds: 280),
          curve: Curves.easeOutBack,

          left: dock.position.dx,
          top: dock.position.dy,

          child: GestureDetector(
            behavior: HitTestBehavior.translucent,

            //--------------------------------------------------
            // Drag Start
            //--------------------------------------------------

            onPanStart: (_) {
              dock.startDragging();
            },

            //--------------------------------------------------
            // Drag Update
            //--------------------------------------------------

            onPanUpdate: (details) {
              dock.updatePosition(
                dock.position + details.delta,
                screen,
              );
            },

            //--------------------------------------------------
            // Drag End
            //--------------------------------------------------

            onPanEnd: (_) {
              dock.stopDragging(screen);
            },

            //--------------------------------------------------
            // Tap
            //--------------------------------------------------

            onTap: () {
              if (!dock.dragging) {
                context.read<NavigationProvider>().goCart();
              }
            },

            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 180),
              opacity: dock.opacity,
              child: AnimatedScale(
                duration: const Duration(milliseconds: 180),
                curve: Curves.easeOut,
                scale: dock.scale,
                child: DynamicCartDock(
                  itemCount: dock.itemCount,
                  totalAmount: dock.totalAmount,
                  expanded: dock.expanded,
                  bounce: dock.bounce,
                  isRightSide: dock.isRightSide,
                  onTap: () {
                    if (!dock.dragging) {
                       context.go(AppRoutes.cart);
                    }
                  },
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}