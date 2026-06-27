import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../shared/widgets/common/app_card.dart';

import '../../data/models/order_details_model.dart';
import 'payment_status_chip.dart';

class OrderPaymentCard extends StatelessWidget {
  const OrderPaymentCard({
    super.key,
    required this.order,
  });

  final OrderDetailsModel order;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      radius: AppRadius.xl,
      child: Column(
        children: [
          //----------------------------------------------------------
          // Header
          //----------------------------------------------------------

          Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: .08),
                  borderRadius: BorderRadius.circular(
                    AppRadius.lg,
                  ),
                ),
                child: const Icon(
                  Icons.account_balance_wallet_outlined,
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
                      "Payment Information",
                      style:
                          AppTextStyles.title3,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      "Secure payment details",
                      style: AppTextStyles.bodySmall
                          .copyWith(
                        color: Colors.grey,
                      ),
                    ),
                  ],
                ),
              ),

              PaymentStatusChip(
                status: order.paymentStatus,
              ),
            ],
          ),

          const Padding(
            padding: EdgeInsets.symmetric(
              vertical: AppSpacing.lg,
            ),
            child: Divider(),
          ),

          _PaymentRow(
            icon: Icons.payments_outlined,
            title: "Payment Method",
            value: _paymentMethodLabel,
          ),

          const SizedBox(height: AppSpacing.md),

          _PaymentRow(
            icon: Icons.receipt_long_outlined,
            title: "Order Amount",
            value:
                "₹${order.totalAmount.toStringAsFixed(2)}",
          ),

          const SizedBox(height: AppSpacing.md),

          _PaymentRow(
            icon: Icons.verified_user_outlined,
            title: "Payment Status",
            value: order.paymentStatus,
            highlight: true,
          ),

          if (order.paymentMethod.toUpperCase() ==
              "COD") ...[
            const SizedBox(height: AppSpacing.lg),

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(
                AppSpacing.md,
              ),
              decoration: BoxDecoration(
                color: Colors.orange.shade50,
                borderRadius:
                    BorderRadius.circular(
                  AppRadius.lg,
                ),
                border: Border.all(
                  color: Colors.orange.shade100,
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.info_outline,
                    color:
                        Colors.orange.shade700,
                  ),

                  const SizedBox(
                    width: AppSpacing.sm,
                  ),

                  Expanded(
                    child: Text(
                      "Please keep the exact amount ready for a faster delivery experience.",
                      style: AppTextStyles.bodySmall
                          .copyWith(
                        color: Colors.orange.shade800,
                        height: 1.4,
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

  String get _paymentMethodLabel {
    switch (order.paymentMethod.toUpperCase()) {
      case "COD":
        return "Cash on Delivery";

      case "RAZORPAY":
        return "Razorpay";

      case "UPI":
        return "UPI";

      case "CARD":
        return "Credit / Debit Card";

      case "WALLET":
        return "Grocio Wallet";

      default:
        return order.paymentMethod;
    }
  }
}

class _PaymentRow extends StatelessWidget {
  const _PaymentRow({
    required this.icon,
    required this.title,
    required this.value,
    this.highlight = false,
  });

  final IconData icon;
  final String title;
  final String value;
  final bool highlight;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          icon,
          size: 20,
          color: AppColors.primary,
        ),

        const SizedBox(
          width: AppSpacing.md,
        ),

        Expanded(
          child: Text(
            title,
            style:
                AppTextStyles.bodyMedium,
          ),
        ),

        Text(
          value,
          style: AppTextStyles.title3.copyWith(
            color: highlight
                ? AppColors.primary
                : Colors.black87,
          ),
        ),
      ],
    );
  }
}