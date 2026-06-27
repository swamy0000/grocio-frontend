import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';

import '../../data/models/order_summary_model.dart';

class OrderItemTile extends StatelessWidget {
  const OrderItemTile({
    super.key,
    required this.item,
  });

  final OrderItemSummary item;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(
        bottom: AppSpacing.md,
      ),
      child: Row(
        children: [
          Container(
            width: 68,
            height: 68,
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(
                AppRadius.lg,
              ),
            ),
            child: item.imageUrl == null
                ? const Icon(
                    Icons.shopping_bag_outlined,
                    size: 30,
                  )
                : ClipRRect(
                    borderRadius: BorderRadius.circular(
                      AppRadius.lg,
                    ),
                    child: Image.network(
                      item.imageUrl!,
                      fit: BoxFit.cover,
                    ),
                  ),
          ),

          const SizedBox(width: AppSpacing.md),

          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  item.productName,
                  style: AppTextStyles.title3,
                ),

                const SizedBox(height: 4),

                Text(
                  item.unit,
                  style: AppTextStyles.bodySmall.copyWith(
                    color: Colors.grey,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  "Qty : ${item.quantity}",
                  style: AppTextStyles.labelLarge,
                ),
              ],
            ),
          ),

          Column(
            crossAxisAlignment:
                CrossAxisAlignment.end,
            children: [
              Text(
                "₹${item.price.toStringAsFixed(0)}",
                style: AppTextStyles.title2.copyWith(
                  color: AppColors.primary,
                ),
              ),

              if (item.oldPrice > item.price)
                Text(
                  "₹${item.oldPrice.toStringAsFixed(0)}",
                  style: AppTextStyles.bodySmall.copyWith(
                    decoration:
                        TextDecoration.lineThrough,
                    color: Colors.grey,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}