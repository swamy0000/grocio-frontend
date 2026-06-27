import '../../../../core/enums/view_state.dart';

import '../../data/models/order_details_model.dart';
import '../../data/models/order_summary_model.dart';

class OrdersState {
  const OrdersState({
    this.state = ViewState.idle,
    this.selectedTab = OrderTab.active,
    this.activeOrders = const [],
    this.completedOrders = const [],
    this.cancelledOrders = const [],
    this.selectedOrder,
    this.errorMessage,
  });

  //----------------------------------------------------------
  // View State
  //----------------------------------------------------------

  final ViewState state;

  //----------------------------------------------------------
  // Selected Tab
  //----------------------------------------------------------

  final OrderTab selectedTab;

  //----------------------------------------------------------
  // Orders
  //----------------------------------------------------------

  final List<OrderSummaryModel> activeOrders;

  final List<OrderSummaryModel> completedOrders;

  final List<OrderSummaryModel> cancelledOrders;

  //----------------------------------------------------------
  // Selected Order
  //----------------------------------------------------------

  final OrderDetailsModel? selectedOrder;

  //----------------------------------------------------------
  // Error
  //----------------------------------------------------------

  final String? errorMessage;

  //----------------------------------------------------------
  // Helpers
  //----------------------------------------------------------

  bool get isLoading => state == ViewState.loading;

  bool get hasError => state == ViewState.error;

  bool get hasOrderDetails => selectedOrder != null;

  bool get hasActiveOrders => activeOrders.isNotEmpty;

  bool get hasCompletedOrders => completedOrders.isNotEmpty;

  bool get hasCancelledOrders => cancelledOrders.isNotEmpty;

  bool get hasAnyOrders =>
      hasActiveOrders ||
      hasCompletedOrders ||
      hasCancelledOrders;

  //----------------------------------------------------------
  // Current Tab Orders
  //----------------------------------------------------------

  List<OrderSummaryModel> get currentOrders {
    switch (selectedTab) {
      case OrderTab.active:
        return activeOrders;

      case OrderTab.completed:
        return completedOrders;

      case OrderTab.cancelled:
        return cancelledOrders;
    }
  }

  //----------------------------------------------------------
  // Copy
  //----------------------------------------------------------

  OrdersState copyWith({
    ViewState? state,
    OrderTab? selectedTab,
    List<OrderSummaryModel>? activeOrders,
    List<OrderSummaryModel>? completedOrders,
    List<OrderSummaryModel>? cancelledOrders,
    OrderDetailsModel? selectedOrder,
    String? errorMessage,
  }) {
    return OrdersState(
      state: state ?? this.state,
      selectedTab: selectedTab ?? this.selectedTab,
      activeOrders: activeOrders ?? this.activeOrders,
      completedOrders:
          completedOrders ?? this.completedOrders,
      cancelledOrders:
          cancelledOrders ?? this.cancelledOrders,
      selectedOrder:
          selectedOrder ?? this.selectedOrder,
      errorMessage: errorMessage,
    );
  }
}

enum OrderTab {
  active,
  completed,
  cancelled,
}