import 'package:grocio/core/network/api_result.dart';

import '../models/wallet_model.dart';
import '../models/wallet_transaction_model.dart';

class WalletRepository {
  //----------------------------------------------------------
  // Wallet Summary
  //----------------------------------------------------------

  Future<ApiResult<WalletModel>> getWallet() async {
    try {
      // TODO
      // Replace with API call

      await Future.delayed(
        const Duration(milliseconds: 700),
      );

      return Success(
        const WalletModel(
          userId: 1,
          balance: 93,
          lifetimeCashback: 520,
          totalAdded: 5000,
          totalSpent: 4907,
        ),
      );
    } catch (e) {
      return Failure(
        e.toString(),
      );
    }
  }

  //----------------------------------------------------------
  // Transactions
  //----------------------------------------------------------

  Future<ApiResult<List<WalletTransactionModel>>>
      getTransactions() async {
    try {
      // TODO
      // Replace with API call

      await Future.delayed(
        const Duration(milliseconds: 600),
      );

      return Success([
        WalletTransactionModel(
          id: 101,
          type: WalletTransactionType.credit,
          status: WalletTransactionStatus.success,
          amount: 500,
          title: "Money Added",
          description: "Added using UPI",
          source: "UPI",
          createdAt: DateTime.now().subtract(
            const Duration(hours: 2),
          ),
        ),

        WalletTransactionModel(
          id: 102,
          type: WalletTransactionType.debit,
          status: WalletTransactionStatus.success,
          amount: 108,
          title: "Order Payment",
          description: "Grocio Order #35",
          source: "ORDER",
          orderId: 35,
          createdAt: DateTime.now().subtract(
            const Duration(days: 1),
          ),
        ),

        WalletTransactionModel(
          id: 103,
          type: WalletTransactionType.cashback,
          status: WalletTransactionStatus.success,
          amount: 20,
          title: "Cashback Earned",
          description: "Order Cashback",
          source: "PROMOTION",
          createdAt: DateTime.now().subtract(
            const Duration(days: 2),
          ),
        ),
      ]);
    } catch (e) {
      return Failure(
        e.toString(),
      );
    }
  }

  //----------------------------------------------------------
  // Add Money
  //----------------------------------------------------------

  Future<ApiResult<void>> addMoney({
    required double amount,
  }) async {
    try {
      // TODO
      // Razorpay API

      await Future.delayed(
        const Duration(seconds: 1),
      );

      return const Success(null);
    } catch (e) {
      return Failure(
        e.toString(),
      );
    }
  }

  //----------------------------------------------------------
  // Refresh
  //----------------------------------------------------------

  Future<ApiResult<WalletModel>> refreshWallet() {
    return getWallet();
  }
}