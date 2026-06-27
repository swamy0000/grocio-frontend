import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';

class CartSummaryCard extends StatelessWidget {
  const CartSummaryCard({
    super.key,
    required this.subtotal,
    required this.discount,
    required this.deliveryCharge,
    this.tax = 0,
    this.platformFee = 0,
    this.productDiscount = 0,
  });

  final double subtotal;

  /// Coupon Discount
  final double discount;

  final double deliveryCharge;

  final double tax;

  final double platformFee;

  /// Product level offers
  final double productDiscount;

  double get total =>
      subtotal -
      productDiscount -
      discount +
      deliveryCharge +
      platformFee +
      tax;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(
        AppSpacing.lg,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
            BorderRadius.circular(
          AppRadius.lg,
        ),
        border: Border.all(
          color: AppColors.softBorder,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(
              alpha: .04,
            ),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Text(
            "Bill Details",
            style:
                AppTextStyles.title2.copyWith(
              fontWeight:
                  FontWeight.bold,
            ),
          ),

          const SizedBox(
            height: AppSpacing.lg,
          ),

          _SummaryRow(
            title: "Item Total",
            value: subtotal,
          ),

          if (productDiscount > 0) ...[
            const SizedBox(height: 10),

            _SummaryRow(
              title: "Product Discount",
              value: productDiscount,
              valueColor: Colors.green,
              prefix: "-",
            ),
          ],

          if (discount > 0) ...[
            const SizedBox(height: 10),

            _SummaryRow(
              title: "Coupon Discount",
              value: discount,
              valueColor: Colors.green,
              prefix: "-",
            ),
          ],

          const SizedBox(height: 10),

          _SummaryRow(
            title: "Delivery Fee",
            value: deliveryCharge,
            valueColor: deliveryCharge == 0
                ? Colors.green
                : null,
            customValue:
                deliveryCharge == 0
                    ? "FREE"
                    : null,
          ),

          if (platformFee > 0) ...[
            const SizedBox(height: 10),

            _SummaryRow(
              title: "Platform Fee",
              value: platformFee,
            ),
          ],

          if (tax > 0) ...[
            const SizedBox(height: 10),

            _SummaryRow(
              title: "Taxes",
              value: tax,
            ),
          ],

          const Padding(
            padding: EdgeInsets.symmetric(
              vertical: AppSpacing.md,
            ),
            child: Divider(),
          ),

          _SummaryRow(
            title: "To Pay",
            value: total,
            isTotal: true,
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
    required this.title,
    required this.value,
    this.valueColor,
    this.prefix = "",
    this.customValue,
    this.isTotal = false,
  });

  final String title;

  final double value;

  final Color? valueColor;

  final String prefix;

  final String? customValue;

  final bool isTotal;

  @override
  Widget build(BuildContext context) {
    final style = isTotal
        ? AppTextStyles.title2.copyWith(
            fontWeight:
                FontWeight.bold,
          )
        : AppTextStyles.bodyMedium;

    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: style,
          ),
        ),
        Text(
          customValue ??
              "$prefix₹${value.toStringAsFixed(2)}",
          style: style.copyWith(
            color: valueColor,
          ),
        ),
      ],
    );
  }
}