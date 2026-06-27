import 'package:dio/dio.dart';
import 'package:grocio/features/auth/data/models/check_phone_request.dart';
import 'package:grocio/features/auth/data/models/check_phone_response.dart';
import 'package:grocio/features/auth/data/models/login_request.dart';
import 'package:grocio/features/auth/data/models/login_response.dart';
import 'package:grocio/features/auth/data/models/register_request.dart';
import 'package:grocio/features/auth/data/models/register_response.dart';
import 'package:grocio/features/auth/data/models/update_pin_request.dart';
import 'package:grocio/features/auth/data/models/update_pin_response.dart';

import '../../../../../core/network/api_constants.dart';
import '../../../../../core/network/api_exception.dart';
import '../../../../../core/network/dio_provider.dart';


class AuthService {
  AuthService({Dio? dio}) : _dio = dio ?? DioProvider.dio;

  final Dio _dio;

  /// ---------------------------------------------------------
  /// Check Phone
  /// ---------------------------------------------------------

  Future<CheckPhoneResponse> checkPhone(
    CheckPhoneRequest request,
  ) async {
    try {
      final response = await _dio.post(
        ApiConstants.checkPhone,
        data: request.toJson(),
      );

      return CheckPhoneResponse.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleException(e);
    }
  }

  /// ---------------------------------------------------------
  /// Register
  /// ---------------------------------------------------------

  Future<RegisterResponse> register(
    RegisterRequest request,
  ) async {
    try {
      final response = await _dio.post(
        ApiConstants.register,
        data: request.toJson(),
      );

      return RegisterResponse.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleException(e);
    }
  }

  /// ---------------------------------------------------------
  /// Login
  /// ---------------------------------------------------------

  Future<LoginResponse> login(
    LoginRequest request,
  ) async {
    try {
      final response = await _dio.post(
        ApiConstants.login,
        data: request.toJson(),
      );

      return LoginResponse.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleException(e);
    }
  }

  /// ---------------------------------------------------------
  /// Update PIN
  /// ---------------------------------------------------------

  Future<UpdatePinResponse> updatePin(
    UpdatePinRequest request,
  ) async {
    try {
      final response = await _dio.post(
        ApiConstants.updatePin,
        data: request.toJson(),
      );

      return UpdatePinResponse.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleException(e);
    }
  }

  /// ---------------------------------------------------------
  /// Exception Mapper
  /// ---------------------------------------------------------

  ApiException _handleException(
    DioException exception,
  ) {
    switch (exception.type) {
      case DioExceptionType.connectionTimeout:
        return const ApiException(
          message: "Connection timeout. Please try again.",
        );

      case DioExceptionType.sendTimeout:
        return const ApiException(
          message: "Request timeout. Please try again.",
        );

      case DioExceptionType.receiveTimeout:
        return const ApiException(
          message: "Server took too long to respond.",
        );

      case DioExceptionType.connectionError:
        return const ApiException(
          message: "No internet connection.",
        );

      case DioExceptionType.badResponse:
        return ApiException(
          message: _extractMessage(exception.response?.data),
          statusCode: exception.response?.statusCode,
        );

      case DioExceptionType.cancel:
        return const ApiException(
          message: "Request cancelled.",
        );

      default:
        return ApiException(
          message: exception.message ?? "Unexpected error occurred.",
        );
    }
  }

  /// ---------------------------------------------------------
  /// Extract Backend Message
  /// ---------------------------------------------------------

  String _extractMessage(dynamic data) {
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