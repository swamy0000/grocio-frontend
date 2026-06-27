import 'package:flutter/material.dart';

import '../../../../core/theme/app_radius.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../shared/widgets/common/app_card.dart';
import '../../data/models/wallet_transaction_model.dart';

class WalletTransactionTile extends StatelessWidget {
  const WalletTransactionTile({
    super.key,
    required this.transaction,
    this.onTap,
  });

  final WalletTransactionModel transaction;

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final isCredit = transaction.type != WalletTransactionType.debit;

    return AppCard(
      onTap: onTap,
      radius: AppRadius.xl,
      child: Row(
        children: [
          //--------------------------------------------------------
          // Icon
          //--------------------------------------------------------
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: _backgroundColor,
              borderRadius: BorderRadius.circular(AppRadius.lg),
            ),
            child: Icon(_icon, color: _iconColor),
          ),

          const SizedBox(width: AppSpacing.md),

          //--------------------------------------------------------
          // Details
          //--------------------------------------------------------
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(transaction.title, style: AppTextStyles.title3),

                const SizedBox(height: 4),

                Text(
                  transaction.description,
                  style: AppTextStyles.bodySmall.copyWith(
                    color: Colors.grey.shade600,
                  ),
                ),

                const SizedBox(height: 8),

                Row(
                  children: [
                    _StatusChip(status: transaction.status),

                    const SizedBox(width: 8),

                    Expanded(
                      child: Text(
                        _formatDate(transaction.createdAt),
                        style: AppTextStyles.caption.copyWith(
                          color: Colors.grey.shade600,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(width: AppSpacing.md),

          //--------------------------------------------------------
          // Amount
          //--------------------------------------------------------
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                "${isCredit ? '+' : '-'}₹${transaction.amount.toStringAsFixed(0)}",
                style: AppTextStyles.title2.copyWith(
                  color: isCredit ? Colors.green : Colors.red,
                ),
              ),

              if (transaction.orderId != null)
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(
                    "#${transaction.orderId}",
                    style: AppTextStyles.caption,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  //--------------------------------------------------------

  IconData get _icon {
    switch (transaction.type) {
      case WalletTransactionType.credit:
        return Icons.south_rounded;

      case WalletTransactionType.debit:
        return Icons.north_rounded;

      case WalletTransactionType.refund:
        return Icons.replay_circle_filled;

      case WalletTransactionType.cashback:
        return Icons.card_giftcard;

      case WalletTransactionType.bonus:
        return Icons.star;
    }
  }

  Color get _iconColor {
    switch (transaction.type) {
      case WalletTransactionType.debit:
        return Colors.red;

      case WalletTransactionType.credit:
      case WalletTransactionType.refund:
        return Colors.green;

      case WalletTransactionType.cashback:
        return Colors.orange;

      case WalletTransactionType.bonus:
        return Colors.blue;
    }
  }

  Color get _backgroundColor {
    switch (transaction.type) {
      case WalletTransactionType.debit:
        return Colors.red.shade50;

      case WalletTransactionType.credit:
      case WalletTransactionType.refund:
        return Colors.green.shade50;

      case WalletTransactionType.cashback:
        return Colors.orange.shade50;

      case WalletTransactionType.bonus:
        return Colors.blue.shade50;
    }
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();

    final diff = now.difference(date);

    if (diff.inDays == 0) {
      return "Today";
    }

    if (diff.inDays == 1) {
      return "Yesterday";
    }

    return "${date.day}/${date.month}/${date.year}";
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.status});

  final WalletTransactionStatus status;

  @override
  Widget build(BuildContext context) {
    Color color;

    String text;

    switch (status) {
      case WalletTransactionStatus.pending:
        color = Colors.orange;
        text = "Pending";
        break;

      case WalletTransactionStatus.failed:
        color = Colors.red;
        text = "Failed";
        break;

      case WalletTransactionStatus.success:
        color = Colors.green;
        text = "Success";
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: .12),
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Text(
        text,
        style: AppTextStyles.caption.copyWith(
          color: color,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
