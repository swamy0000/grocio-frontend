import 'package:dio/dio.dart';

import '../../../../core/api/api_endpoints.dart';
import '../../../../core/network/api_exception.dart';
import '../../../../core/network/dio_provider.dart';
import '../models/product_details_model.dart';
import '../models/product_summary_model.dart';
import '../models/subcategory_model.dart';

class ProductsService {
  ProductsService({Dio? dio}) : _dio = dio ?? DioProvider.dio;

  final Dio _dio;

  Future<List<SubcategoryModel>> getCategorySubcategories(
    String categoryId,
  ) async {
    try {
      final response = await _dio.get(
        ApiEndpoints.categorySubcategories(categoryId),
      );

      final results = (response.data as List<dynamic>?) ?? [];

      return results
          .cast<Map<String, dynamic>>()
          .map(SubcategoryModel.fromJson)
          .toList();
    } on DioException catch (e) {
      throw _handleException(e);
    }
  }

  Future<List<ProductSummaryModel>> getCategoryProducts(
    String categoryId,
  ) async {
    try {
      final response = await _dio.get(
        ApiEndpoints.categoryProducts(categoryId),
      );

      final data = response.data;

      if (data is! Map<String, dynamic>) {
        throw const ApiException(message: 'Invalid products response.');
      }

      final products = data['products'] as List<dynamic>? ?? [];

      return products
          .cast<Map<String, dynamic>>()
          .map(ProductSummaryModel.fromJson)
          .toList();
    } on DioException catch (e) {
      throw _handleException(e);
    }
  }

  Future<List<ProductSummaryModel>> getProductsBySubcategory(
    String subcategoryId,
  ) async {
    try {
      final response = await _dio.get(
        ApiEndpoints.productsBySubcategory(subcategoryId),
      );

      final data = response.data;

      if (data is! Map<String, dynamic>) {
        throw const ApiException(message: 'Invalid products response.');
      }

      final products = data['products'] as List<dynamic>? ?? [];

      return products
          .cast<Map<String, dynamic>>()
          .map(ProductSummaryModel.fromJson)
          .toList();
    } on DioException catch (e) {
      throw _handleException(e);
    }
  }

  Future<ProductDetailsModel> getProductDetails(String productId) async {
    try {
      final response = await _dio.get(ApiEndpoints.productById(productId));

      return ProductDetailsModel.fromJson(
        response.data as Map<String, dynamic>,
      );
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
