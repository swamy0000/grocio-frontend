import '../../../../core/network/api_exception.dart';
import '../../../../core/network/api_result.dart';
import '../models/product_details_model.dart';
import '../models/product_summary_model.dart';
import '../models/subcategory_model.dart';
import '../services/products_service.dart';

class ProductsRepository {
  ProductsRepository({ProductsService? productsService})
    : _productsService = productsService ?? ProductsService();

  final ProductsService _productsService;

  Future<ApiResult<List<SubcategoryModel>>> getCategorySubcategories(
    String categoryId,
  ) async {
    try {
      final response = await _productsService.getCategorySubcategories(
        categoryId,
      );

      return Success(response);
    } on ApiException catch (e) {
      return Failure(e.message, statusCode: e.statusCode);
    } catch (_) {
      return const Failure('Unable to load subcategories.');
    }
  }

  Future<ApiResult<List<ProductSummaryModel>>> getCategoryProducts(
    String categoryId,
  ) async {
    try {
      final response = await _productsService.getCategoryProducts(categoryId);

      return Success(response);
    } on ApiException catch (e) {
      return Failure(e.message, statusCode: e.statusCode);
    } catch (_) {
      return const Failure('Unable to load products.');
    }
  }

  Future<ApiResult<List<ProductSummaryModel>>> getProductsBySubcategory(
    String subcategoryId,
  ) async {
    try {
      final response = await _productsService.getProductsBySubcategory(
        subcategoryId,
      );

      return Success(response);
    } on ApiException catch (e) {
      return Failure(e.message, statusCode: e.statusCode);
    } catch (_) {
      return const Failure('Unable to load subcategory products.');
    }
  }

  Future<ApiResult<ProductDetailsModel>> getProductDetails(
    String productId,
  ) async {
    try {
      final response = await _productsService.getProductDetails(productId);
      return Success(response);
    } on ApiException catch (e) {
      return Failure(e.message, statusCode: e.statusCode);
    } catch (_) {
      return const Failure('Unable to load product details.');
    }
  }
}
