import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_spacing.dart';
import '../../../core/theme/app_text_styles.dart';

class ProductName extends StatelessWidget {
  const ProductName({
    super.key,
    required this.name,
    this.brand,
    this.unit,
    this.maxLines = 2,
    this.compact = false,
  });

  final String name;
  final String? brand;
  final String? unit;
  final int maxLines;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        //------------------------------------------
        // Brand
        //------------------------------------------

        if (!compact && (brand ?? '').isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(
              bottom: AppSpacing.xxs,
            ),
            child: Text(
              brand!.toUpperCase(),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.caption.copyWith(
                color: AppColors.textHint,
                fontWeight: FontWeight.w600,
                letterSpacing: .5,
              ),
            ),
          ),

        //------------------------------------------
        // Product Name
        //------------------------------------------

        Text(
          name,
          maxLines: compact ? 1 : maxLines,
          overflow: TextOverflow.ellipsis,
          style: AppTextStyles.title3.copyWith(
            fontSize: compact ? 15 : null,
            fontWeight: FontWeight.w700,
            height: compact ? 1.1 : 1.25,
            color: AppColors.textPrimary,
          ),
        ),

        //------------------------------------------
        // Unit
        //------------------------------------------

        if ((unit ?? '').isNotEmpty)
          Padding(
            padding: EdgeInsets.only(
              top: compact ? 2 : AppSpacing.xxs,
            ),
            child: Text(
              unit!,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.bodySmall.copyWith(
                fontSize: compact ? 11 : null,
                color: AppColors.textSecondary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
      ],
    );
  }
}