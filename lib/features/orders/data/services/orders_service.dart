import 'package:dio/dio.dart';

import '../../../../core/api/api_endpoints.dart';
import '../../../../core/network/api_exception.dart';
import '../../../../core/network/dio_provider.dart';

import '../models/order_details_model.dart';
import '../models/order_summary_model.dart';

class OrdersService {
  OrdersService({
    Dio? dio,
  }) : _dio = dio ?? DioProvider.dio;

  final Dio _dio;

  //----------------------------------------------------------
  // User Orders
  //----------------------------------------------------------

  Future<List<OrderSummaryModel>> getUserOrders(
    int userId,
  ) async {
    try {
      final response = await _dio.get(
        ApiEndpoints.userOrders(userId),
      );

      final results =
          (response.data as List<dynamic>?) ?? [];

      return results
          .cast<Map<String, dynamic>>()
          .map(OrderSummaryModel.fromJson)
          .toList();
    } on DioException catch (e) {
      throw _handleException(e);
    }
  }

  //----------------------------------------------------------
  // Orders By Status
  //----------------------------------------------------------

  Future<List<OrderSummaryModel>> getOrdersByStatus(int userId,
    String status,
  ) async {
    try {
      final response = await _dio.get(
        ApiEndpoints.ordersByStatus(userId,status),
      );

      final results =
          (response.data as List<dynamic>?) ?? [];

      return results
          .cast<Map<String, dynamic>>()
          .map(OrderSummaryModel.fromJson)
          .toList();
    } on DioException catch (e) {
      throw _handleException(e);
    }
  }

  //----------------------------------------------------------
  // Order Details
  //----------------------------------------------------------

  Future<OrderDetailsModel> getOrderDetails(
    int orderId,
  ) async {
    try {
      final response = await _dio.get(
        ApiEndpoints.orderDetails(orderId),
      );

      return OrderDetailsModel.fromJson(
        response.data as Map<String, dynamic>,
      );
    } on DioException catch (e) {
      throw _handleException(e);
    }
  }

  //----------------------------------------------------------
  // Exception Handler
  //----------------------------------------------------------

  ApiException _handleException(
    DioException exception,
  ) {
    switch (exception.type) {
      case DioExceptionType.connectionTimeout:
        return const ApiException(
          message:
              "Connection timeout. Please try again.",
        );

      case DioExceptionType.sendTimeout:
        return const ApiException(
          message:
              "Request timeout. Please try again.",
        );

      case DioExceptionType.receiveTimeout:
        return const ApiException(
          message:
              "Server took too long to respond.",
        );

      case DioExceptionType.connectionError:
        return const ApiException(
          message: "No internet connection.",
        );

      case DioExceptionType.badResponse:
        return ApiException(
          message: _extractMessage(
            exception.response?.data,
          ),
          statusCode:
              exception.response?.statusCode,
        );

      case DioExceptionType.cancel:
        return const ApiException(
          message: "Request cancelled.",
        );

      default:
        return ApiException(
          message:
              exception.message ??
              "Unexpected error occurred.",
        );
    }
  }

  //----------------------------------------------------------
  // Error Parser
  //----------------------------------------------------------

  String _extractMessage(
    dynamic data,
  ) {
    if (data == null) {
      return "Unknown server error.";
    }

    if (data is Map<String, dynamic>) {
      if (data["message"] != null) {
        return data["message"].toString();
      }

      if (data["error"] != null) {
        return data["error"].toString();
      }
    }

    return "Something went wrong.";
  }
}