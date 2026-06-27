import 'package:dio/dio.dart';

import '../../../../core/api/api_endpoints.dart';
import '../../../../core/network/api_exception.dart';
import '../../../../core/network/dio_provider.dart';

import '../models/address_action_response.dart';
import '../models/address_model.dart';
import '../models/address_request.dart';

class AddressesService {
  AddressesService({Dio? dio}) : _dio = dio ?? DioProvider.dio;

  final Dio _dio;

  //----------------------------------------------------------
  // Get Addresses
  //----------------------------------------------------------

  Future<List<AddressModel>> getAddresses(int userId) async {
    try {
      final response = await _dio.get(
        ApiEndpoints.userAddresses(userId.toString()),
      );

      final data = response.data as List<dynamic>;

      return data
          .map((json) => AddressModel.fromJson(json as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw _handleException(e);
    }
  }

  //----------------------------------------------------------
  // Add Address
  //----------------------------------------------------------

  Future<AddressActionResponse> addAddress(AddressRequest request) async {
    try {
      final response = await _dio.post(
        ApiEndpoints.addAddress,
        data: request.toJson(),
      );

      return AddressActionResponse.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleException(e);
    }
  }

  //----------------------------------------------------------
  // Update Address
  //----------------------------------------------------------

  Future<AddressActionResponse> updateAddress({
    required int addressId,
    required AddressRequest request,
  }) async {
    try {
      final response = await _dio.put(
        ApiEndpoints.updateAddress(addressId.toString()),
        data: request.toJson(),
      );

      return AddressActionResponse.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleException(e);
    }
  }

  //----------------------------------------------------------
  // Delete Address
  //----------------------------------------------------------

  Future<AddressActionResponse> deleteAddress(int addressId) async {
    try {
      final response = await _dio.delete(
        ApiEndpoints.deleteAddress(addressId.toString()),
      );

      return AddressActionResponse.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleException(e);
    }
  }

  //----------------------------------------------------------
  // Set Default Address
  //----------------------------------------------------------

  Future<AddressActionResponse> setDefaultAddress({
    required int userId,
    required int addressId,
  }) async {
    try {
      final response = await _dio.put(
        ApiEndpoints.setDefaultAddress(userId.toString(), addressId.toString()),
      );

      return AddressActionResponse.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleException(e);
    }
  }

  //----------------------------------------------------------
  // Handle Exception
  //----------------------------------------------------------

  ApiException _handleException(DioException exception) {
    switch (exception.type) {
      case DioExceptionType.connectionTimeout:
        return const ApiException(message: "Connection timeout.");

      case DioExceptionType.sendTimeout:
        return const ApiException(message: "Request timeout.");

      case DioExceptionType.receiveTimeout:
        return const ApiException(message: "Server timeout.");

      case DioExceptionType.connectionError:
        return const ApiException(message: "No internet connection.");

      case DioExceptionType.badResponse:
        return ApiException(
          message: _extractMessage(exception.response?.data),
          statusCode: exception.response?.statusCode,
        );

      case DioExceptionType.cancel:
        return const ApiException(message: "Request cancelled.");

      default:
        return ApiException(message: exception.message ?? "Unexpected error.");
    }
  }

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
