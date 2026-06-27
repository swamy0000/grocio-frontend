import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../shared/widgets/common/app_card.dart';

import '../../data/models/order_details_model.dart';
import 'order_status_chip.dart';

class OrderHeroCard extends StatelessWidget {
  const OrderHeroCard({
    super.key,
    required this.order,
  });

  final OrderDetailsModel order;

  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: "order_${order.orderId}",
      child: Material(
        color: Colors.transparent,
        child: AppCard(
          radius: AppRadius.xxl,
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //--------------------------------------------------
              // Header
              //--------------------------------------------------

              Row(
                children: [
                  Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: .08),
                      borderRadius: BorderRadius.circular(
                        AppRadius.xl,
                      ),
                    ),
                    child: const Icon(
                      Icons.shopping_bag_outlined,
                      size: 34,
                      color: AppColors.primary,
                    ),
                  ),

                  const SizedBox(width: AppSpacing.md),

                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Order #${order.orderId}",
                          style:
                              AppTextStyles.headline3,
                        ),

                        const SizedBox(height: 4),

                        Text(
                          order.formattedOrderDate,
                          style: AppTextStyles.bodySmall
                              .copyWith(
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),

                  OrderStatusChip(
                    status: order.status,
                  ),
                ],
              ),

              const SizedBox(
                height: AppSpacing.xl,
              ),

              //--------------------------------------------------
              // Summary
              //--------------------------------------------------

              Row(
                children: [
                  Expanded(
                    child: _InfoTile(
                      icon: Icons.currency_rupee,
                      title: "Amount",
                      value:
                          "₹${order.totalAmount.toStringAsFixed(0)}",
                    ),
                  ),

                  const SizedBox(width: AppSpacing.md),

                  Expanded(
                    child: _InfoTile(
                      icon: Icons.shopping_cart_outlined,
                      title: "Items",
                      value:
                          "${order.items.length}",
                    ),
                  ),

                  const SizedBox(width: AppSpacing.md),

                  Expanded(
                    child: _InfoTile(
                      icon: Icons.payment,
                      title: "Payment",
                      value: order.paymentMethod,
                    ),
                  ),
                ],
              ),

              const SizedBox(
                height: AppSpacing.xl,
              ),

              Divider(
                color: Colors.grey.shade200,
              ),

              const SizedBox(
                height: AppSpacing.md,
              ),

              //--------------------------------------------------
              // Product Preview
              //--------------------------------------------------

              Row(
                children: [
                  const Icon(
                    Icons.local_offer_outlined,
                    color: AppColors.primary,
                  ),

                  const SizedBox(width: 8),

                  Expanded(
                    child: Text(
                      _subtitle,
                      style: AppTextStyles.title3,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  String get _subtitle {
    if (order.items.isEmpty) {
      return "No products";
    }

    if (order.items.length == 1) {
      return order.items.first.productName;
    }

    return "${order.items.first.productName} +${order.items.length - 1} more";
  }
}

class _InfoTile extends StatelessWidget {
  const _InfoTile({
    required this.icon,
    required this.title,
    required this.value,
  });

  final IconData icon;
  final String title;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(
        AppSpacing.md,
      ),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius:
            BorderRadius.circular(
          AppRadius.lg,
        ),
      ),
      child: Column(
        children: [
          Icon(
            icon,
            color: AppColors.primary,
            size: 22,
          ),

          const SizedBox(height: 8),

          Text(
            value,
            textAlign: TextAlign.center,
            style: AppTextStyles.title3,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),

          const SizedBox(height: 2),

          Text(
            title,
            style: AppTextStyles.caption.copyWith(
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}