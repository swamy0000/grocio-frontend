import '../../../../core/enums/view_state.dart';

import '../../data/models/wallet_model.dart';
import '../../data/models/wallet_transaction_model.dart';

class WalletState {
  final ViewState state;

  final WalletModel? wallet;

  final List<WalletTransactionModel> transactions;

  final String? errorMessage;

  final bool isRefreshing;

  final int selectedQuickAmount;

  const WalletState({
    this.state = ViewState.idle,
    this.wallet,
    this.transactions = const [],
    this.errorMessage,
    this.isRefreshing = false,
    this.selectedQuickAmount = 500,
  });

  //----------------------------------------------------------
  // Helpers
  //----------------------------------------------------------

  bool get isLoading =>
      state == ViewState.loading;

  bool get hasWallet =>
      wallet != null;

  bool get hasTransactions =>
      transactions.isNotEmpty;

  bool get isEmpty =>
      wallet == null &&
      transactions.isEmpty;

  //----------------------------------------------------------
  // Copy
  //----------------------------------------------------------

  WalletState copyWith({
    ViewState? state,
    WalletModel? wallet,
    List<WalletTransactionModel>? transactions,
    String? errorMessage,
    bool? isRefreshing,
    int? selectedQuickAmount,
    bool clearError = false,
  }) {
    return WalletState(
      state: state ?? this.state,
      wallet: wallet ?? this.wallet,
      transactions:
          transactions ?? this.transactions,
      errorMessage:
          clearError
              ? null
              : errorMessage ??
                  this.errorMessage,
      isRefreshing:
          isRefreshing ??
              this.isRefreshing,
      selectedQuickAmount:
          selectedQuickAmount ??
              this.selectedQuickAmount,
    );
  }
}