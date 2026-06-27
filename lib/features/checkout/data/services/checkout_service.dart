import 'package:dio/dio.dart';

import '../../../../core/network/api_constants.dart';
import '../../../../core/network/api_exception.dart';
import '../../../../core/network/dio_provider.dart';

import '../models/payment_method_model.dart';

class CheckoutService {
  CheckoutService({Dio? dio})
      : _dio = dio ?? DioProvider.dio;

  final Dio _dio;

  //---------------------------------------------------------
  // Payment Methods
  //---------------------------------------------------------

  Future<List<PaymentMethodModel>>
      getPaymentMethods() async {
    try {
      final response = await _dio.get(
        ApiConstants.paymentModes,
      );

      return (response.data as List)
          .map(
            (e) => PaymentMethodModel.fromJson(e),
          )
          .toList()
        ..sort(
          (a, b) => a.displayOrder.compareTo(
            b.displayOrder,
          ),
        );
    } on DioException catch (e) {
      throw _handleException(e);
    }
  }

  //---------------------------------------------------------
  // Exception Mapper
  //---------------------------------------------------------

  ApiException _handleException(
    DioException exception,
  ) {
    switch (exception.type) {
      case DioExceptionType.connectionTimeout:
        return const ApiException(
          message: "Connection timeout.",
        );

      case DioExceptionType.receiveTimeout:
        return const ApiException(
          message: "Server timeout.",
        );

      case DioExceptionType.sendTimeout:
        return const ApiException(
          message: "Request timeout.",
        );

      case DioExceptionType.connectionError:
        return const ApiException(
          message:
              "No internet connection.",
        );

      case DioExceptionType.badResponse:
        return ApiException(
          message: _extractMessage(
            exception.response?.data,
          ),
          statusCode:
              exception.response?.statusCode,
        );

      default:
        return ApiException(
          message:
              exception.message ??
              "Unexpected error occurred.",
        );
    }
  }

  //---------------------------------------------------------
  // Extract Server Message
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
}