import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';

import '../../data/models/wallet_transaction_model.dart';

import 'wallet_transaction_tile.dart';

class WalletTransactionList extends StatelessWidget {
  const WalletTransactionList({
    super.key,
    required this.transactions,
    this.onViewAll,
  });

  final List<WalletTransactionModel> transactions;

  final VoidCallback? onViewAll;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment:
          CrossAxisAlignment.start,
      children: [
        //----------------------------------------------------------
        // Header
        //----------------------------------------------------------

        Row(
          children: [
            const Icon(
              Icons.receipt_long_rounded,
              color: AppColors.primary,
            ),

            const SizedBox(
              width: AppSpacing.sm,
            ),

            Text(
              "Recent Transactions",
              style: AppTextStyles.headline3,
            ),

            const Spacer(),

            if (transactions.length > 5)
              TextButton(
                onPressed: onViewAll,
                child: const Text(
                  "View All",
                ),
              ),
          ],
        ),

        const SizedBox(
          height: AppSpacing.sm,
        ),

        Text(
          "Your latest wallet activity",
          style: AppTextStyles.bodySmall.copyWith(
            color: Colors.grey.shade600,
          ),
        ),

        const SizedBox(
          height: AppSpacing.lg,
        ),

        //----------------------------------------------------------
        // List
        //----------------------------------------------------------

        ListView.separated(
          shrinkWrap: true,
          physics:
              const NeverScrollableScrollPhysics(),
          itemCount: transactions.length > 5
              ? 5
              : transactions.length,
          separatorBuilder: (_, __) =>
              const SizedBox(
            height: AppSpacing.md,
          ),
          itemBuilder: (_, index) {
            return WalletTransactionTile(
              transaction:
                  transactions[index],
            );
          },
        ),
      ],
    );
  }
}