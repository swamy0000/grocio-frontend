import 'package:flutter/material.dart';

import '../../../../core/enums/view_state.dart';
import '../../../../core/network/api_result.dart';

import '../../data/models/wallet_model.dart';
import '../../data/models/wallet_transaction_model.dart';
import '../../data/repository/wallet_repository.dart';

import '../state/wallet_state.dart';

class WalletProvider extends ChangeNotifier {
  WalletProvider({
    required WalletRepository repository,
  }) : _repository = repository;

  final WalletRepository _repository;

  WalletState _state = const WalletState();

  WalletState get state => _state;

  //----------------------------------------------------------
  // Getters
  //----------------------------------------------------------

  bool get isLoading => _state.isLoading;

  bool get isRefreshing => _state.isRefreshing;

  WalletModel? get wallet => _state.wallet;

  List<WalletTransactionModel> get transactions =>
      _state.transactions;

  int get selectedQuickAmount =>
      _state.selectedQuickAmount;

  String? get errorMessage =>
      _state.errorMessage;

  //----------------------------------------------------------
  // State
  //----------------------------------------------------------

  void _setState(WalletState value) {
    _state = value;
    notifyListeners();
  }

  void _setLoading() {
    _setState(
      _state.copyWith(
        state: ViewState.loading,
        clearError: true,
      ),
    );
  }

  void _setRefreshing(bool value) {
    _setState(
      _state.copyWith(
        isRefreshing: value,
      ),
    );
  }

  void _setError(String message) {
    _setState(
      _state.copyWith(
        state: ViewState.error,
        errorMessage: message,
      ),
    );
  }

  //----------------------------------------------------------
  // Initial Load
  //----------------------------------------------------------

  Future<void> load() async {
    _setLoading();

    final walletFuture =
        _repository.getWallet();

    final transactionFuture =
        _repository.getTransactions();

    final walletResult =
        await walletFuture;

    final transactionResult =
        await transactionFuture;

    if (walletResult
        is Failure<WalletModel>) {
      _setError(walletResult.message);
      return;
    }

    if (transactionResult
        is Failure<
            List<WalletTransactionModel>>) {
      _setError(transactionResult.message);
      return;
    }

    final walletSuccess =
        walletResult as Success<WalletModel>;

    final transactionSuccess =
        transactionResult
            as Success<
                List<
                    WalletTransactionModel>>;

    _setState(
      _state.copyWith(
        state: ViewState.success,
        wallet: walletSuccess.data,
        transactions:
            List.unmodifiable(
          transactionSuccess.data,
        ),
        clearError: true,
      ),
    );
  }

  //----------------------------------------------------------
  // Refresh
  //----------------------------------------------------------

  Future<void> refresh() async {
    _setRefreshing(true);

    await load();

    _setRefreshing(false);
  }

  //----------------------------------------------------------
  // Quick Amount
  //----------------------------------------------------------

  void selectQuickAmount(
    int amount,
  ) {
    if (amount ==
        _state.selectedQuickAmount) {
      return;
    }

    _setState(
      _state.copyWith(
        selectedQuickAmount:
            amount,
      ),
    );
  }

  //----------------------------------------------------------
  // Add Money
  //----------------------------------------------------------

  Future<bool> addMoney() async {
    final result =
        await _repository.addMoney(
      amount: _state
          .selectedQuickAmount
          .toDouble(),
    );

    if (result is Failure<void>) {
      _setError(result.message);
      return false;
    }

    await refresh();

    return true;
  }
}