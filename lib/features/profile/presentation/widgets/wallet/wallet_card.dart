import 'package:flutter/material.dart';
import 'package:grocio/core/theme/app_radius.dart';
import 'package:grocio/core/theme/app_spacing.dart';
import 'package:grocio/core/theme/app_text_styles.dart';
import 'package:grocio/shared/widgets/buttons/app_primary_button.dart';
import 'package:grocio/shared/widgets/buttons/app_secondary_button.dart';
import 'package:grocio/shared/widgets/common/app_card.dart';

class WalletCard extends StatelessWidget {
  const WalletCard({
    super.key,
    required this.balance,
    this.onTap,
    this.onAddMoney,
    this.onHistory,
  });

  final double balance;

  final VoidCallback? onTap;
  final VoidCallback? onAddMoney;
  final VoidCallback? onHistory;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      radius: AppRadius.xxl,
      padding: const EdgeInsets.all(AppSpacing.lg),
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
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
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(AppRadius.lg),
                ),
                child: const Icon(
                  Icons.account_balance_wallet_outlined,
                  color: Colors.white,
                ),
              ),

              const SizedBox(width: AppSpacing.md),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Grocio Wallet", style: AppTextStyles.title2),

                    const SizedBox(height: 2),

                    Text(
                      "Available Balance",
                      style: AppTextStyles.bodySmall.copyWith(
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: AppSpacing.xl),

          //----------------------------------------------------------
          // Balance
          //----------------------------------------------------------
          Text(
            "₹ ${balance.toStringAsFixed(2)}",
            style: AppTextStyles.headline1.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: AppSpacing.sm),

          Text(
            "Use wallet balance for faster checkout and instant refunds.",
            style: AppTextStyles.bodySmall.copyWith(
              color: Colors.grey.shade600,
            ),
          ),

          const SizedBox(height: AppSpacing.xl),

          //----------------------------------------------------------
          // Buttons
          //----------------------------------------------------------
          Row(
            children: [
              Expanded(
                child: AppPrimaryButton(
                  text: "Add Money",
                  icon: Icons.add,
                  onPressed: onAddMoney,
                ),
              ),

              if (onHistory != null) ...[
                const SizedBox(width: AppSpacing.md),

                Expanded(
                  child: AppSecondaryButton(
                    text: "History",
                    icon: Icons.history,
                    onPressed: onHistory!,
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}
