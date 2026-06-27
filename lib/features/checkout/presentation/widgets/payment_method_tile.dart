import 'package:flutter/material.dart';

import '../../../../core/constants/app_images.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';

import '../../../../shared/widgets/common/app_svg_icon.dart';

import '../../data/models/payment_method_model.dart';

class PaymentMethodTile extends StatelessWidget {
  const PaymentMethodTile({
    super.key,
    required this.method,
    required this.selected,
    required this.onTap,
  });

  final PaymentMethodModel method;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final enabled = method.isAvailable;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeInOut,
      margin: const EdgeInsets.only(
        bottom: AppSpacing.md,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius:
            BorderRadius.circular(AppRadius.lg),
        border: Border.all(
          color: selected
              ? Colors.black
              : AppColors.divider,
          width: selected ? 1.5 : 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius:
              BorderRadius.circular(AppRadius.lg),
          onTap: enabled ? onTap : null,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.lg,
              vertical: 18,
            ),
            child: Row(
              children: [
                //------------------------------------------------
                // Logo
                //------------------------------------------------

                Container(
                  width: 54,
                  height: 54,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius:
                        BorderRadius.circular(14),
                  ),
                  child: Center(
                    child: AppSvgIcon(
                      asset: _asset(method.icon),
                      size: 28,
                    ),
                  ),
                ),

                const SizedBox(width: 16),

                //------------------------------------------------
                // Details
                //------------------------------------------------

                Expanded(
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              method.name,
                              style: AppTextStyles
                                  .title3
                                  .copyWith(
                                fontWeight:
                                    FontWeight.w700,
                                color: enabled
                                    ? Colors.black
                                    : Colors.grey,
                              ),
                            ),
                          ),

                          //------------------------------------------------
                          // Recommended
                          //------------------------------------------------

                          if (method.code ==
                                  "RAZORPAY" &&
                              enabled)
                            Container(
                              padding:
                                  const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              decoration:
                                  BoxDecoration(
                                color:
                                    Colors.green.shade50,
                                borderRadius:
                                    BorderRadius.circular(
                                  30,
                                ),
                              ),
                              child: Text(
                                "Recommended",
                                style:
                                    AppTextStyles.caption
                                        .copyWith(
                                  color: Colors
                                      .green.shade700,
                                  fontWeight:
                                      FontWeight.w600,
                                ),
                              ),
                            ),
                        ],
                      ),

                      const SizedBox(height: 6),

                      Text(
                        _subtitle(method.code),
                        style: AppTextStyles.bodySmall
                            .copyWith(
                          color:
                              AppColors.textSecondary,
                          height: 1.3,
                        ),
                      ),

                      //------------------------------------------------
                      // Coming Soon
                      //------------------------------------------------

                      if (method.comingSoon) ...[
                        const SizedBox(height: 12),

                        Container(
                          padding:
                              const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration:
                              BoxDecoration(
                            color:
                                Colors.orange.shade50,
                            borderRadius:
                                BorderRadius.circular(
                              20,
                            ),
                          ),
                          child: Text(
                            "Coming Soon",
                            style:
                                AppTextStyles.caption
                                    .copyWith(
                              color: Colors.orange,
                              fontWeight:
                                  FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),

                const SizedBox(width: 16),

                //------------------------------------------------
                // Selection
                //------------------------------------------------

                AnimatedContainer(
                  duration:
                      const Duration(milliseconds: 220),
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: selected
                          ? Colors.black
                          : Colors.grey.shade400,
                      width: 2,
                    ),
                  ),
                  child: AnimatedScale(
                    duration: const Duration(
                      milliseconds: 220,
                    ),
                    scale: selected ? 1 : 0,
                    child: Center(
                      child: Container(
                        width: 10,
                        height: 10,
                        decoration:
                            const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  //----------------------------------------------------------
  // Subtitle
  //----------------------------------------------------------

  String _subtitle(String code) {
    switch (code) {
      case "RAZORPAY":
        return "Cards • UPI • Wallets • Net Banking";

      case "PHONEPE":
        return "Fast & secure UPI payments";

      case "GOOGLE_PAY":
        return "Instant UPI payments";

      case "WALLET":
        return "Pay using your Grocio Wallet";

      case "COD":
        return "Pay when your order arrives";

      default:
        return "";
    }
  }

  //----------------------------------------------------------
  // Asset
  //----------------------------------------------------------

  String _asset(String icon) {
    switch (icon.toLowerCase()) {
      case "wallet":
        return AppImages.wallet;

      case "phonepe":
        return AppImages.phonePe;

      case "gpay":
        return AppImages.gpay;

      case "razorpay":
        return AppImages.razorpay;

      case "cod":
        return AppImages.cod;

      default:
        return AppImages.wallet;
    }
  }
}