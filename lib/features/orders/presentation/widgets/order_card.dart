 import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/app_routes.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../shared/widgets/common/app_card.dart';

import '../../data/models/order_status.dart';
import '../../data/models/order_summary_model.dart';

import 'order_status_chip.dart';

class OrderCard extends StatelessWidget {
  const OrderCard({
    super.key,
    required this.order,
  });

  final OrderSummaryModel order;

  @override
  Widget build(BuildContext context) {
    final first = order.items.isEmpty ? null : order.items.first;

    return Hero(
      tag: "order_${order.orderId}",
      child: Material(
        color: Colors.transparent,
        child: AppCard(
          radius: AppRadius.xxl,
          padding: const EdgeInsets.all(AppSpacing.lg),
          onTap: () {
            context.push(
              AppRoutes.orderDetails,
              extra: order.orderId,
            );
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              //================ HEADER =================//

              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Expanded(
                    child: OrderStatusChip(
                      status: order.status,
                    ),
                  ),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [

                      Text(
                        "₹${order.totalAmount.toStringAsFixed(0)}",
                        style: AppTextStyles.title2.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 2),

                      Text(
                        order.paymentMethod.toUpperCase(),
                        style: AppTextStyles.bodySmall.copyWith(
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: AppSpacing.lg),

              //================ PRODUCT =================//

              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [

                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: AppColors.background,
                      borderRadius: BorderRadius.circular(
                        AppRadius.lg,
                      ),
                    ),
                    child: first?.imageUrl == null
                        ? const Icon(
                            Icons.shopping_bag_outlined,
                          )
                        : ClipRRect(
                            borderRadius: BorderRadius.circular(
                              AppRadius.lg,
                            ),
                            child: Image.network(
                              first!.imageUrl!,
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
                          first?.productName ?? "Order",
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.title2,
                        ),

                        const SizedBox(height: 4),

                        Text(
                          order.subtitle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.bodySmall.copyWith(
                            color: Colors.grey,
                          ),
                        ),

                        const SizedBox(height: 6),

                        Text(
                          "${order.itemCount} item${order.itemCount > 1 ? "s" : ""} • ${order.formattedDate}",
                          style: AppTextStyles.bodySmall.copyWith(
                            color: Colors.grey,
                          ),
                        ),

                        const SizedBox(height: 4),

                        Text(
                          order.orderNumber,
                          style: AppTextStyles.bodySmall.copyWith(
                            color: Colors.grey.shade500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              //================ DELIVERY STATUS =================//

              if (order.status.canTrack) ...[

                const SizedBox(height: AppSpacing.lg),

                ClipRRect(
                  borderRadius: BorderRadius.circular(
                    AppRadius.pill,
                  ),
                  child: LinearProgressIndicator(
                    value: order.status.progress,
                    minHeight: 6,
                  ),
                ),

                const SizedBox(height: 8),

                Row(
                  children: [

                    Icon(
                      order.status.icon,
                      size: 16,
                      color: order.status.color,
                    ),

                    const SizedBox(width: 6),

                    Expanded(
                      child: Text(
                        order.status.displayName,
                        style: AppTextStyles.bodySmall.copyWith(
                          color: Colors.grey,
                        ),
                      ),
                    ),

                    const Text(
                      "Live",
                      style: TextStyle(
                        color: Colors.green,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ],

              //================ OTP =================//

              if (order.status.showOtp) ...[

                const SizedBox(height: AppSpacing.lg),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: AppSpacing.xs,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.orange.shade50,
                    borderRadius: BorderRadius.circular(
                      AppRadius.lg,
                    ),
                  ),
                  child: Row(
                    children: [

                      Icon(
                        Icons.lock_outline,
                        color: Colors.orange.shade700,
                        size: 16,
                      ),

                      const SizedBox(width: 8),

                      Expanded(
                        child: Text(
                          "Delivery OTP",
                          style: AppTextStyles.labelLarge,
                        ),
                      ),

                      Text(
                        order.deliveryOtp,
                        style: AppTextStyles.title3.copyWith(
                          letterSpacing: 2,
                        ),
                      ),
                    ],
                  ),
                ),
              ],

              const SizedBox(height: AppSpacing.lg),

              //================ ACTIONS =================//

              Row(
                children: [

                  if (order.status.canTrack)
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.location_searching,
                        ),
                        label: const Text("Track"),
                      ),
                    ),

                  if (order.status.canTrack)
                    const SizedBox(width: AppSpacing.md),

                  Expanded(
                    child: FilledButton.icon(
                      onPressed: () {
                        context.push(
                          AppRoutes.orderDetails,
                          extra: order.orderId,
                        );
                      },
                      icon: const Icon(
                        Icons.arrow_forward,
                        size: 18,
                      ),
                      label: const Text("Details"),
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
}