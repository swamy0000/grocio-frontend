import 'package:flutter/material.dart';
import 'package:grocio/features/cart/data/models/cart_item_response.dart';
import 'package:provider/provider.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../shared/widgets/buttons/quantity_button.dart';
import '../../../../shared/widgets/common/app_card.dart';
import '../../../../shared/widgets/network/app_network_image.dart';
import '../providers/cart_provider.dart';

class CartItemCard extends StatelessWidget {
  final CartItemResponse item;

  const CartItemCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();

    final qty = item.qtyCount;

    return AppCard(
      padding: const EdgeInsets.all(AppSpacing.md),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          //------------------------------------------------
          // Product Image
          //------------------------------------------------
          Container(
            width: 82,
            height: 82,
            decoration: BoxDecoration(
              color: AppColors.grey50,
              borderRadius: BorderRadius.circular(AppRadius.lg),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: AppNetworkImage(
                imageUrl: item.img,
                fit: BoxFit.contain,
                backgroundColor: Colors.transparent,
              ),
            ),
          ),

          const SizedBox(width: AppSpacing.md),

          //------------------------------------------------
          // Details
          //------------------------------------------------
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.title3.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  item.qty,
                  style: AppTextStyles.bodySmall.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  "₹${item.price.toStringAsFixed(0)}",
                  style: AppTextStyles.title3.copyWith(
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
                ),

                const SizedBox(height: AppSpacing.md),

                Row(
                  children: [
                    QuantityButton(
                      quantity: qty,
                      onAdd: () {
                        cart.increaseById(item.id);
                      },
                      onRemove: () {
                        cart.decreaseById(item.id);
                      },
                    ),

                    const Spacer(),

                    TextButton.icon(
                      onPressed: () {
                        cart.removeById(item.id);
                      },
                      icon: const Icon(
                        Icons.delete_outline,
                        size: 18,
                        color: Colors.red,
                      ),
                      label: Text(
                        "Remove",
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: Colors.red,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
