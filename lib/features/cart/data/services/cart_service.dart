import 'package:dio/dio.dart';
import 'package:grocio/features/checkout/data/models/payment_method_model.dart';
import 'package:grocio/features/checkout/data/models/payment_verification_request.dart';

import '../../../../core/network/api_constants.dart';
import '../../../../core/network/api_exception.dart';
import '../../../../core/network/dio_provider.dart';

import '../models/cart_item_response.dart';
import '../models/cart_sync_request.dart';

class CartService {
  CartService({Dio? dio}) : _dio = dio ?? DioProvider.dio;

  final Dio _dio;

  //---------------------------------------------------------
  // Sync Cart
  //---------------------------------------------------------

  Future<List<CartItemResponse>> syncCart({
    required int userId,
    required List<CartSyncRequest> items,
  }) async {
    try {
      final response = await _dio.post(
        "${ApiConstants.cartSync}/$userId",
        data: items.map((e) => e.toJson()).toList(),
      );

      return (response.data as List)
          .map((e) => CartItemResponse.fromJson(e))
          .toList();
    } on DioException catch (e) {
      throw _handleException(e);
    }
  }

  //---------------------------------------------------------
  // Get Cart
  //---------------------------------------------------------

  Future<List<CartItemResponse>> getCart({required int userId}) async {
    try {
      final response = await _dio.get("${ApiConstants.cart}/$userId");

      return (response.data as List)
          .map((e) => CartItemResponse.fromJson(e))
          .toList();
    } on DioException catch (e) {
      throw _handleException(e);
    }
  }

  //---------------------------------------------------------
  // Validate Cart
  //---------------------------------------------------------

  Future<Map<String, dynamic>> validateCart({required int userId}) async {
    try {
      final response = await _dio.get("${ApiConstants.cartValidate}/$userId");

      return Map<String, dynamic>.from(response.data);
    } on DioException catch (e) {
      throw _handleException(e);
    }
  }

  //---------------------------------------------------------
  // Checkout
  //---------------------------------------------------------

  Future<Map<String, dynamic>> checkout({
    required Map<String, dynamic> request,
  }) async {
    try {
      final response = await _dio.post(ApiConstants.checkout, data: request);

      return Map<String, dynamic>.from(response.data);
    } on DioException catch (e) {
      throw _handleException(e);
    }
  }

  //---------------------------------------------------------
  // Exception Mapper
  //---------------------------------------------------------

  ApiException _handleException(DioException exception) {
    switch (exception.type) {
      case DioExceptionType.connectionTimeout:
        return const ApiException(message: "Connection timeout.");

      case DioExceptionType.receiveTimeout:
        return const ApiException(message: "Server timeout.");

      case DioExceptionType.sendTimeout:
        return const ApiException(message: "Request timeout.");

      case DioExceptionType.connectionError:
        return const ApiException(message: "No internet connection.");

      case DioExceptionType.badResponse:
        return ApiException(
          message: _extractMessage(exception.response?.data),
          statusCode: exception.response?.statusCode,
        );

      default:
        return ApiException(
          message: exception.message ?? "Unexpected error occurred.",
        );
    }
  }

  //---------------------------------------------------------
  // Extract Message
  //---------------------------------------------------------

  String _extractMessage(dynamic data) {
    if (data == null) {
      return "Unknown server error.";
    }

    if (data is Map<String, dynamic>) {
      if (data["message"] != null) {
        return data["message"];
      }

      if (data["error"] != null) {
        return data["error"];
      }
    }

    return "Something went wrong.";
  }

  //---------------------------------------------------------
  // Payment Methods
  //---------------------------------------------------------

  //---------------------------------------------------------
  // Verify Payment
  //---------------------------------------------------------

  Future<Map<String, dynamic>> verifyPayment({
    required PaymentVerificationRequest request,
  }) async {
    try {
      final response = await _dio.post(
        ApiConstants.verifyPayment,
        data: request.toJson(),
      );

      return Map<String, dynamic>.from(response.data);
    } on DioException catch (e) {
      throw _handleException(e);
    }
  }

  Future<List<PaymentMethodModel>> getPaymentMethods() async {
    try {
      final response = await _dio.get(ApiConstants.paymentModes);

      return (response.data as List)
          .map((e) => PaymentMethodModel.fromJson(e))
          .toList()
        ..sort((a, b) => a.displayOrder.compareTo(b.displayOrder));
    } on DioException catch (e) {
      throw _handleException(e);
    }
  }
}
