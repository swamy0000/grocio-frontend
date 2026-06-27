import 'package:dio/dio.dart';

import '../../../../core/network/api_constants.dart';
import '../../../../core/network/api_exception.dart';
import '../../../../core/network/dio_provider.dart';

import '../models/categories_response.dart';

class CategoriesService {
  CategoriesService({Dio? dio}) : _dio = dio ?? DioProvider.dio;

  final Dio _dio;

  Future<CategoriesResponse> getCategories() async {
    try {
      final response = await _dio.get(ApiConstants.categories);

      return CategoriesResponse.fromJson(response.data);
    } on DioException catch (e) {
      throw _handleException(e);
    }
  }

  ApiException _handleException(DioException exception) {
    switch (exception.type) {
      case DioExceptionType.connectionTimeout:
        return const ApiException(
          message: 'Connection timeout. Please try again.',
        );
      case DioExceptionType.sendTimeout:
        return const ApiException(
          message: 'Request timeout. Please try again.',
        );
      case DioExceptionType.receiveTimeout:
        return const ApiException(message: 'Server took too long to respond.');
      case DioExceptionType.connectionError:
        return const ApiException(message: 'No internet connection.');
      case DioExceptionType.badResponse:
        return ApiException(
          message: _extractMessage(exception.response?.data),
          statusCode: exception.response?.statusCode,
        );
      case DioExceptionType.cancel:
        return const ApiException(message: 'Request cancelled.');
      default:
        return ApiException(
          message: exception.message ?? 'Unexpected error occurred.',
        );
    }
  }

  String _extractMessage(dynamic data) {
    if (data == null) {
      return 'Unknown server error.';
    }

    if (data is Map<String, dynamic>) {
      if (data['message'] != null) {
        return data['message'].toString();
      }

      if (data['error'] != null) {
        return data['error'].toString();
      }
    }

    return 'Something went wrong.';
  }
}
