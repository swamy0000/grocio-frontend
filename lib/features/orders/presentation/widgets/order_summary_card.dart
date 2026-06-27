import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../shared/widgets/common/app_card.dart';

import '../../data/models/order_details_model.dart';

class OrderSummaryCard extends StatelessWidget {
  const OrderSummaryCard({super.key, required this.order});

  final OrderDetailsModel order;

  @override
  Widget build(BuildContext context) {
    final savings =
        (order.itemTotal + order.deliveryFee + order.handlingCharge) -
        order.totalAmount;

    return AppCard(
      radius: AppRadius.xl,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          //--------------------------------------------------
          // Header
          //--------------------------------------------------
          Row(
            children: [
              Container(
                width: 50,
                height: 50,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: .08),
                  borderRadius: BorderRadius.circular(AppRadius.lg),
                ),
                child: const Icon(
                  Icons.receipt_long_outlined,
                  color: AppColors.primary,
                ),
              ),

              const SizedBox(width: AppSpacing.md),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Bill Summary", style: AppTextStyles.title3),

                    const SizedBox(height: 2),

                    Text(
                      "Price breakup",
                      style: AppTextStyles.bodySmall.copyWith(
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const Padding(
            padding: EdgeInsets.symmetric(vertical: AppSpacing.lg),
            child: Divider(),
          ),

          //--------------------------------------------------
          // Rows
          //--------------------------------------------------
          _row("Items Total", order.itemTotal),

          const SizedBox(height: AppSpacing.md),

          _row(
            "Delivery Fee",
            order.deliveryFee,
            isFree: order.deliveryFee == 0,
          ),

          const SizedBox(height: AppSpacing.md),

          _row("Handling Charge", order.handlingCharge),

          if (order.couponDiscount > 0) ...[
            const SizedBox(height: AppSpacing.md),

            _row("Coupon Discount", -order.couponDiscount, isDiscount: true),
          ],

          const Padding(
            padding: EdgeInsets.symmetric(vertical: AppSpacing.lg),
            child: Divider(),
          ),

          _row("Grand Total", order.totalAmount, isTotal: true),

          //--------------------------------------------------
          // Savings
          //--------------------------------------------------
          if (savings > 0) ...[
            const SizedBox(height: AppSpacing.lg),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: Colors.green.shade50,
                borderRadius: BorderRadius.circular(AppRadius.lg),
                border: Border.all(color: Colors.green.shade100),
              ),
              child: Row(
                children: [
                  const Icon(Icons.savings_outlined, color: Colors.green),

                  const SizedBox(width: 8),

                  Expanded(
                    child: Text(
                      "You saved ₹${savings.toStringAsFixed(0)} on this order 🎉",
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: Colors.green.shade800,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _row(
    String title,
    double value, {
    bool isTotal = false,
    bool isDiscount = false,
    bool isFree = false,
  }) {
    final textStyle = isTotal ? AppTextStyles.title2 : AppTextStyles.bodyMedium;

    Color? color;

    String display;

    if (isFree) {
      display = "FREE";
      color = Colors.green;
    } else if (isDiscount) {
      display = "- ₹${value.abs().toStringAsFixed(0)}";
      color = Colors.green;
    } else {
      display = "₹${value.toStringAsFixed(0)}";
    }

    return Row(
      children: [
        Expanded(child: Text(title, style: textStyle)),
        Text(
          display,
          style: textStyle.copyWith(
            color: color,
            fontWeight: isTotal ? FontWeight.bold : FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
