import 'package:flutter/material.dart';
import 'package:grocio/core/theme/app_colors.dart';
import 'package:grocio/core/theme/app_spacing.dart';

/// Common spacers for consistent layout
class CommonSpacer {
  CommonSpacer._();

  static const SizedBox xs = SizedBox(height: AppSpacing.xs);
  static const SizedBox sm = SizedBox(height: AppSpacing.sm);
  static const SizedBox md = SizedBox(height: AppSpacing.md);
  static const SizedBox lg = SizedBox(height: AppSpacing.lg);
  static const SizedBox xl = SizedBox(height: AppSpacing.xl);
  static const SizedBox xxl = SizedBox(height: AppSpacing.xxl);
  static const SizedBox xxxl = SizedBox(height: AppSpacing.xxxl);
  static const SizedBox huge = SizedBox(height: AppSpacing.xxxl);
  static const SizedBox mega = SizedBox(height: AppSpacing.xxxl);

  static const SizedBox hXs = SizedBox(width: AppSpacing.xs);
  static const SizedBox hSm = SizedBox(width: AppSpacing.sm);
  static const SizedBox hMd = SizedBox(width: AppSpacing.md);
  static const SizedBox hLg = SizedBox(width: AppSpacing.lg);
  static const SizedBox hXl = SizedBox(width: AppSpacing.xl);
  static const SizedBox hXxl = SizedBox(width: AppSpacing.xxl);
  static const SizedBox hXxxl = SizedBox(width: AppSpacing.xxxl);
  static const SizedBox hHuge = SizedBox(width: AppSpacing.xxxl);
  static const SizedBox hMega = SizedBox(width: AppSpacing.xxxl);
}

/// Common dividers for UI separation
class CommonDivider {
  CommonDivider._();

  static const Divider standard = Divider(
    color: AppColors.border,
    thickness: 1.0,
  );

  static const Divider light = Divider(
    color: AppColors.divider,
    thickness: 1.0,
  );

  static Widget vertical({
    double height = 24.0,
    Color color = AppColors.border,
  }) {
    return SizedBox(
      height: height,
      child: VerticalDivider(color: color, thickness: 1.0),
    );
  }
}

/// Common padding helpers
class CommonPadding {
  CommonPadding._();

  static const EdgeInsets all = EdgeInsets.all(AppSpacing.lg);
  static const EdgeInsets allSymmetric = EdgeInsets.symmetric(
    horizontal: AppSpacing.lg,
  );
  static const EdgeInsets horizontal = EdgeInsets.symmetric(
    horizontal: AppSpacing.lg,
  );
  static const EdgeInsets vertical = EdgeInsets.symmetric(
    vertical: AppSpacing.lg,
  );
  static const EdgeInsets top = EdgeInsets.only(top: AppSpacing.lg);
  static const EdgeInsets bottom = EdgeInsets.only(bottom: AppSpacing.lg);
  static const EdgeInsets left = EdgeInsets.only(left: AppSpacing.lg);
  static const EdgeInsets right = EdgeInsets.only(right: AppSpacing.lg);
}
