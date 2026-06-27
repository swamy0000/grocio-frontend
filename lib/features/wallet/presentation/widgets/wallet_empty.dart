import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';

class WalletEmpty extends StatelessWidget {
  const WalletEmpty({super.key, this.onAddMoney});

  final VoidCallback? onAddMoney;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppSpacing.xxl),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppRadius.xl),
        border: Border.all(color: AppColors.softBorder),
      ),
      child: Column(
        children: [
          Container(
            width: 84,
            height: 84,
            decoration: BoxDecoration(
              color: AppColors.primary.withValues(alpha: .08),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.account_balance_wallet_outlined,
              color: AppColors.primary,
              size: 42,
            ),
          ),

          const SizedBox(height: AppSpacing.lg),

          Text(
            "No Transactions Yet",
            style: AppTextStyles.headline3,
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: AppSpacing.sm),

          Text(
            "Your wallet activity will appear here once you add money, receive cashback, or pay using your Grocio Wallet.",
            style: AppTextStyles.bodyMedium.copyWith(
              color: Colors.grey.shade600,
              height: 1.6,
            ),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: AppSpacing.xl),

          FilledButton.icon(
            onPressed: onAddMoney,
            icon: const Icon(Icons.add_circle_outline),
            label: const Text("Add Money"),
          ),
        ],
      ),
    );
  }
}
