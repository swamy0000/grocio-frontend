 import 'package:flutter/material.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../data/models/order_details_model.dart';
import '../../data/models/order_status.dart';

class OrderActionBar extends StatelessWidget {
  const OrderActionBar({
    super.key,
    required this.order,
  });

  final OrderDetailsModel order;

  @override
  Widget build(BuildContext context) {
    final left = _leftAction(context);
    final right = _rightAction(context);

    return SafeArea(
      top: false,
      child: Container(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.md,
          AppSpacing.sm,
          AppSpacing.md,
          AppSpacing.md,
        ),
        child: Row(
          children: [
            Expanded(child: left),

            if (right != null) ...[
              const SizedBox(width: AppSpacing.md),
              Expanded(child: right),
            ],
          ],
        ),
      ),
    );
  }

  //----------------------------------------------------------
  // LEFT ACTION
  //----------------------------------------------------------

  Widget _leftAction(BuildContext context) {
    switch (order.status) {
      case "CONFIRMED":
        return OutlinedButton.icon(
          onPressed: () {
            // TODO Cancel Order
          },
          icon: const Icon(Icons.close_rounded),
          label: const Text("Cancel"),
        );

      case "PACKED":
        return OutlinedButton.icon(
          onPressed: () {
            // TODO Support
          },
          icon: const Icon(Icons.support_agent),
          label: const Text("Support"),
        );

      case "OUT_FOR_DELIVERY":
        return OutlinedButton.icon(
          onPressed: () {
            // TODO Call Rider
          },
          icon: const Icon(Icons.call_outlined),
          label: const Text("Call Rider"),
        );

      case "DELIVERED":
        return OutlinedButton.icon(
          onPressed: () {
            // TODO Rate Order
          },
          icon: const Icon(Icons.star_outline),
          label: const Text("Rate"),
        );

      case "CANCELLED":
        return OutlinedButton.icon(
          onPressed: () {
            // TODO Help
          },
          icon: const Icon(Icons.support_agent),
          label: const Text("Help"),
        );

      default:
        return OutlinedButton.icon(
          onPressed: () {},
          icon: const Icon(Icons.support_agent),
          label: const Text("Help"),
        );
    }
  }

  //----------------------------------------------------------
  // RIGHT ACTION
  //----------------------------------------------------------

  Widget? _rightAction(BuildContext context) {
    switch (order.status) {
      case "CONFIRMED":
        return FilledButton.icon(
          onPressed: () {
            // TODO Track
          },
          icon: const Icon(Icons.local_shipping_outlined),
          label: const Text("Track"),
        );

      case "PACKED":
        return FilledButton.icon(
          onPressed: () {
            // TODO Track
          },
          icon: const Icon(Icons.local_shipping_outlined),
          label: const Text("Track"),
        );

      case "OUT_FOR_DELIVERY":
        return FilledButton.icon(
          onPressed: () {
            // TODO Live Tracking
          },
          icon: const Icon(Icons.location_searching),
          label: const Text("Track Live"),
        );

      case "DELIVERED":
        return FilledButton.icon(
          onPressed: () {
            // TODO Buy Again
          },
          icon: const Icon(Icons.shopping_cart_outlined),
          label: const Text("Buy Again"),
        );

      case "CANCELLED":
        return FilledButton.icon(
          onPressed: () {
            // TODO Download Invoice
          },
          icon: const Icon(Icons.receipt_long_outlined),
          label: const Text("Invoice"),
        );

      default:
        return null;
    }
  }
}