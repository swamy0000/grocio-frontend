import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

class PriceWidget extends StatelessWidget {
  const PriceWidget({
    super.key,
    required this.price,
    this.oldPrice = 0,
    this.currency = "₹",
    this.compact = false,
  });

  final double price;
  final double oldPrice;
  final String currency;

  /// Home = false
  /// Category = true
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final hasDiscount = oldPrice > price;
    final discount = (oldPrice - price).round();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        //-----------------------------------
        // Selling Price
        //-----------------------------------
        Text(
          "$currency${price.toStringAsFixed(0)}",
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: AppTextStyles.title3.copyWith(
            fontSize: compact ? 17 : null,
            fontWeight: FontWeight.w800,
            height: 1,
            color: AppColors.textPrimary,
          ),
        ),

        if (hasDiscount) ...[
          SizedBox(height: compact ? 1 : 3),

          //-----------------------------------
          // Old Price
          //-----------------------------------
          Text(
            "$currency${oldPrice.toStringAsFixed(0)}",
            style: AppTextStyles.caption.copyWith(
              fontSize: compact ? 10 : null,
              color: AppColors.textHint,
              decoration: TextDecoration.lineThrough,
              height: 1,
            ),
          ),

          SizedBox(height: compact ? 1 : 2),

          //-----------------------------------
          // Discount
          //-----------------------------------
          Text(
            "SAVE ₹$discount",
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.caption.copyWith(
              fontSize: compact ? 10 : null,
              color: Colors.green.shade700,
              fontWeight: FontWeight.w700,
              height: 1,
            ),
          ),
        ],
      ],
    );
  }
}
