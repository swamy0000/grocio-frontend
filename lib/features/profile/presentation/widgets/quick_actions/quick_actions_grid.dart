import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:grocio/app/app_routes.dart';
import 'package:grocio/core/theme/app_spacing.dart';

import 'quick_action_card.dart';

class QuickActionsGrid extends StatelessWidget {
  const QuickActionsGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: AppSpacing.md,
      mainAxisSpacing: AppSpacing.md,
      childAspectRatio: 1.25,
      children: [
        QuickActionCard(
          title: "Orders",
          subtitle: "View your orders",
          icon: Icons.shopping_bag_outlined,
          onTap: () {
            context.push(AppRoutes.orders);
          },
        ),

        QuickActionCard(
          title: "Addresses",
          subtitle: "Manage delivery",
          icon: Icons.location_on_outlined,
          onTap: () {
            context.push(AppRoutes.addresses);
          },
        ),

        QuickActionCard(
          title: "Wishlist",
          subtitle: "Saved products",
          icon: Icons.favorite_border,
          onTap: () {},
        ),

        QuickActionCard(
          title: "Rewards",
          subtitle: "Grocio Points",
          icon: Icons.card_giftcard_outlined,
          onTap: () {},
        ),
      ],
    );
  }
}
