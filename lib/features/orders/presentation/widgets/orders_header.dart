import 'package:flutter/material.dart';

import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../shared/widgets/common/app_card.dart';

class OrdersHeader extends StatelessWidget {
  const OrdersHeader({
    super.key,
    required this.orderCount,
  });

  final int orderCount;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.md,
        AppSpacing.md,
        AppSpacing.md,
        AppSpacing.sm,
      ),
      child: AppCard(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Row(
            children: [

              Expanded(
                child: _Item(
                  title: "$orderCount",
                  subtitle: "Orders",
                  icon: Icons.shopping_bag_outlined,
                ),
              ),

              Expanded(
                child: _Item(
                  title: "9 min",
                  subtitle: "Avg Delivery",
                  icon: Icons.flash_on_rounded,
                ),
              ),

              Expanded(
                child: _Item(
                  title: "98%",
                  subtitle: "On Time",
                  icon: Icons.task_alt,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Item extends StatelessWidget {
  const _Item({
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  final String title;
  final String subtitle;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [

        Icon(icon),

        const SizedBox(height: 8),

        Text(
          title,
          style: AppTextStyles.title2,
        ),

        const SizedBox(height: 2),

        Text(
          subtitle,
          style: AppTextStyles.bodySmall,
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}