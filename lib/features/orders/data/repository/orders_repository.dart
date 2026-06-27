import 'package:grocio/features/orders/data/models/order_status.dart';

import '../../../../core/network/api_exception.dart';
import '../../../../core/network/api_result.dart';

import '../models/order_details_model.dart';
import '../models/order_summary_model.dart';
import '../services/orders_service.dart';

class OrdersRepository {
  OrdersRepository({
    OrdersService? ordersService,
  }) : _ordersService = ordersService ?? OrdersService();

  final OrdersService _ordersService;

  //----------------------------------------------------------
  // User Orders
  //----------------------------------------------------------

  Future<ApiResult<List<OrderSummaryModel>>> getUserOrders(
    int userId,
  ) async {
    try {
      final response = await _ordersService.getUserOrders(
        userId,
      );

      return Success(response);
    } on ApiException catch (e) {
      return Failure(
        e.message,
        statusCode: e.statusCode,
      );
    } catch (_) {
      return const Failure(
        "Unable to load orders.",
      );
    }
  }

  //----------------------------------------------------------
  // Orders By Status
  //----------------------------------------------------------

  Future<ApiResult<List<OrderSummaryModel>>> getOrdersByStatus(int userId,
    String status,
  ) async {
    try {
      final response =
          await _ordersService.getOrdersByStatus(userId,
        status,
      );

      return Success(response);
    } on ApiException catch (e) {
      return Failure(
        e.message,
        statusCode: e.statusCode,
      );
    } catch (_) {
      return const Failure(
        "Unable to load orders.",
      );
    }
  }

  //----------------------------------------------------------
  // Order Details
  //----------------------------------------------------------

  Future<ApiResult<OrderDetailsModel>> getOrderDetails(
    int orderId,
  ) async {
    try {
      final response =
          await _ordersService.getOrderDetails(
        orderId,
      );

      return Success(response);
    } on ApiException catch (e) {
      return Failure(
        e.message,
        statusCode: e.statusCode,
      );
    } catch (_) {
      return const Failure(
        "Unable to load order details.",
      );
    }
  }

  //----------------------------------------------------------
  // Active Orders
  //----------------------------------------------------------

  Future<ApiResult<List<OrderSummaryModel>>> getActiveOrders(int userId) async {
    try {
      final confirmed =
          await _ordersService.getOrdersByStatus(userId,
        OrderStatusValues.confirmed,
      );

      final packed =
          await _ordersService.getOrdersByStatus(userId,
        OrderStatusValues.packed,
      );

      final outForDelivery =
          await _ordersService.getOrdersByStatus(userId,
        OrderStatusValues.outForDelivery,
      );

      final orders = <OrderSummaryModel>[
        ...confirmed,
        ...packed,
        ...outForDelivery,
      ];

      orders.sort(
        (a, b) => b.orderTime.compareTo(
          a.orderTime,
        ),
      );

      return Success(orders);
    } on ApiException catch (e) {
      return Failure(
        e.message,
        statusCode: e.statusCode,
      );
    } catch (_) {
      return const Failure(
        "Unable to load active orders.",
      );
    }
  }

  //----------------------------------------------------------
  // Completed Orders
  //----------------------------------------------------------

  Future<ApiResult<List<OrderSummaryModel>>> getCompletedOrders(int userId) async {
    return getOrdersByStatus(userId,
      OrderStatusValues.delivered,
    );
  }

  //----------------------------------------------------------
  // Cancelled Orders
  //----------------------------------------------------------

  Future<ApiResult<List<OrderSummaryModel>>> getCancelledOrders(int userId) async {
    return getOrdersByStatus(userId,
      OrderStatusValues.cancelled,
    );
  }
}