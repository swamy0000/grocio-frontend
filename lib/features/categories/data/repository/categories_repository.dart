import '../../../../core/network/api_exception.dart';
import '../../../../core/network/api_result.dart';

import '../models/categories_response.dart';
import '../services/categories_service.dart';

class CategoriesRepository {
  CategoriesRepository({CategoriesService? categoriesService})
    : _categoriesService = categoriesService ?? CategoriesService();

  final CategoriesService _categoriesService;

  Future<ApiResult<CategoriesResponse>> getCategories() async {
    try {
      final response = await _categoriesService.getCategories();

      return Success(response);
    } on ApiException catch (e) {
      return Failure(e.message, statusCode: e.statusCode);
    } catch (_) {
      return const Failure('Unable to load categories.');
    }
  }
}
