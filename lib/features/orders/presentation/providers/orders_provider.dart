import 'package:flutter/material.dart';
import 'package:grocio/features/auth/data/repository/auth_repository.dart';

import '../../../../core/enums/view_state.dart';
import '../../../../core/network/api_result.dart';
import '../../data/models/order_details_model.dart';
import '../../data/models/order_summary_model.dart';
import '../../data/repository/orders_repository.dart';
import '../state/orders_state.dart';

class OrdersProvider extends ChangeNotifier {
  OrdersProvider({
    required OrdersRepository repository,
    required AuthRepository authRepository,
  }) : _repository = repository,
       _authRepository = authRepository;

  final OrdersRepository _repository;
  final AuthRepository _authRepository;

  OrdersState _state = const OrdersState();

  OrdersState get state => _state;

  //----------------------------------------------------------
  // Getters
  //----------------------------------------------------------

  bool get isLoading => _state.isLoading;

  String? get errorMessage => _state.errorMessage;

  OrderTab get selectedTab => _state.selectedTab;

  List<OrderSummaryModel> get orders => _state.currentOrders;

  OrderDetailsModel? get orderDetails => _state.selectedOrder;

  //----------------------------------------------------------
  // State
  //----------------------------------------------------------

  void _setState(OrdersState value) {
    _state = value;
    notifyListeners();
  }

  void _setLoading() {
    _setState(_state.copyWith(state: ViewState.loading, errorMessage: null));
  }

  void _setError(String message) {
    _setState(_state.copyWith(state: ViewState.error, errorMessage: message));
  }

  //----------------------------------------------------------
  // Initial Load
  //----------------------------------------------------------

  Future<void> loadOrders() async {
    switch (_state.selectedTab) {
      case OrderTab.active:
        await loadActiveOrders();
        break;

      case OrderTab.completed:
        await loadCompletedOrders();
        break;

      case OrderTab.cancelled:
        await loadCancelledOrders();
        break;
    }
  }

  Future<int> _getUserId() async {
    final userId = await _authRepository.getUserId();

    if (userId == null) {
      throw Exception("User session expired.");
    }

    return userId;
  }

  //----------------------------------------------------------
  // Active Orders
  //----------------------------------------------------------

  Future<void> loadActiveOrders({bool forceRefresh = false}) async {
    if (!forceRefresh && _state.activeOrders.isNotEmpty) {
      _setState(
        _state.copyWith(selectedTab: OrderTab.active, state: ViewState.success),
      );
      return;
    }

    _setLoading();

    final userId = await _getUserId();
    final result = await _repository.getActiveOrders(userId);

    if (result is Failure<List<OrderSummaryModel>>) {
      _setError(result.message);
      return;
    }

    final success = result as Success<List<OrderSummaryModel>>;

    _setState(
      _state.copyWith(
        state: ViewState.success,
        activeOrders: success.data,
        selectedTab: OrderTab.active,
        errorMessage: null,
      ),
    );
  }

  //----------------------------------------------------------
  // Completed
  //----------------------------------------------------------

  Future<void> loadCompletedOrders({bool forceRefresh = false}) async {
    if (!forceRefresh && _state.completedOrders.isNotEmpty) {
      _setState(
        _state.copyWith(
          selectedTab: OrderTab.completed,
          state: ViewState.success,
        ),
      );
      return;
    }

    _setLoading();
    final userId = await _getUserId();

    final result = await _repository.getCompletedOrders(userId);

    if (result is Failure<List<OrderSummaryModel>>) {
      _setError(result.message);
      return;
    }

    final success = result as Success<List<OrderSummaryModel>>;

    _setState(
      _state.copyWith(
        state: ViewState.success,
        completedOrders: success.data,
        selectedTab: OrderTab.completed,
        errorMessage: null,
      ),
    );
  }

  //----------------------------------------------------------
  // Cancelled
  //----------------------------------------------------------

  Future<void> loadCancelledOrders({bool forceRefresh = false}) async {
    if (!forceRefresh && _state.cancelledOrders.isNotEmpty) {
      _setState(
        _state.copyWith(
          selectedTab: OrderTab.cancelled,
          state: ViewState.success,
        ),
      );
      return;
    }

    _setLoading();
    final userId = await _getUserId();
    final result = await _repository.getCancelledOrders(userId);

    if (result is Failure<List<OrderSummaryModel>>) {
      _setError(result.message);
      return;
    }

    final success = result as Success<List<OrderSummaryModel>>;

    _setState(
      _state.copyWith(
        state: ViewState.success,
        cancelledOrders: success.data,
        selectedTab: OrderTab.cancelled,
        errorMessage: null,
      ),
    );
  }

  //----------------------------------------------------------
  // Change Tab
  //----------------------------------------------------------
  Future<void> changeTab(OrderTab tab) async {
    if (tab == _state.selectedTab) return;

    // Immediately change selected tab
    _setState(_state.copyWith(selectedTab: tab));

    switch (tab) {
      case OrderTab.active:
        await loadActiveOrders();
        break;

      case OrderTab.completed:
        await loadCompletedOrders();
        break;

      case OrderTab.cancelled:
        await loadCancelledOrders();
        break;
    }
  }
  //----------------------------------------------------------
  // Refresh
  //----------------------------------------------------------

  Future<void> refresh() async {
    switch (_state.selectedTab) {
      case OrderTab.active:
        await loadActiveOrders(forceRefresh: true);
        break;

      case OrderTab.completed:
        await loadCompletedOrders(forceRefresh: true);
        break;

      case OrderTab.cancelled:
        await loadCancelledOrders(forceRefresh: true);
        break;
    }
  }

  //----------------------------------------------------------
  // Order Details
  //----------------------------------------------------------

  Future<bool> loadOrderDetails(int orderId) async {
    _setLoading();

    final result = await _repository.getOrderDetails(orderId);

    if (result is Failure<OrderDetailsModel>) {
      _setError(result.message);
      return false;
    }

    final success = result as Success<OrderDetailsModel>;

    _setState(
      _state.copyWith(
        state: ViewState.success,
        selectedOrder: success.data,
        errorMessage: null,
      ),
    );

    return true;
  }

  //----------------------------------------------------------
  // Clear Details
  //----------------------------------------------------------

  void clearOrderDetails() {
    _setState(_state.copyWith(selectedOrder: null));
  }
}
