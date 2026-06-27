import 'package:flutter/foundation.dart';

import 'package:grocio/core/enums/view_state.dart';
import 'package:grocio/core/network/api_result.dart';

import '../../data/models/product_summary_model.dart';
import '../../data/models/subcategory_model.dart';
import '../../data/repository/products_repository.dart';
import '../state/category_products_state.dart';

class CategoryProductsProvider extends ChangeNotifier {
  CategoryProductsProvider({required ProductsRepository repository})
    : _repository = repository;

  final ProductsRepository _repository;

  CategoryProductsState _state = const CategoryProductsState();

  CategoryProductsState get state => _state;

  bool get isLoading => _state.state == ViewState.loading;

  bool get hasData => _state.hasData;

  String? get errorMessage => _state.errorMessage;

  int? get selectedSubcategoryId => _state.selectedSubcategoryId;

  void _setState(CategoryProductsState value) {
    _state = value;
    notifyListeners();
  }

  void _setLoading() {
    _setState(_state.copyWith(state: ViewState.loading, errorMessage: null));
  }

  void _setSuccess({
    required List<SubcategoryModel> subcategories,
    required List<ProductSummaryModel> products,
    int? selectedSubcategoryId,
  }) {
    _setState(
      _state.copyWith(
        state: ViewState.success,
        subcategories: List.unmodifiable(subcategories),
        products: List.unmodifiable(products),
        selectedSubcategoryId: selectedSubcategoryId,
        errorMessage: null,
      ),
    );
  }

  void _setError(String message) {
    _setState(_state.copyWith(state: ViewState.error, errorMessage: message));
  }

  Future<void> load(int categoryId) async {
    _setLoading();

    final results = await Future.wait([
      _repository.getCategorySubcategories(categoryId.toString()),
      _repository.getCategoryProducts(categoryId.toString()),
    ]);

    final subcategoryResult = results[0] as ApiResult<List<SubcategoryModel>>;

    final productResult = results[1] as ApiResult<List<ProductSummaryModel>>;

    if (subcategoryResult is Failure<List<SubcategoryModel>>) {
      _setError(subcategoryResult.message);
      return;
    }

    if (productResult is Failure<List<ProductSummaryModel>>) {
      _setError(productResult.message);
      return;
    }

    final subcategories =
        (subcategoryResult as Success<List<SubcategoryModel>>).data;

    final products = (productResult as Success<List<ProductSummaryModel>>).data;

    _setSuccess(
      subcategories: subcategories,
      products: products,
      selectedSubcategoryId: subcategories.isNotEmpty
          ? subcategories.first.id
          : null,
    );
  }

  Future<void> selectSubcategory(int? subcategoryId, int categoryId) async {
    if (subcategoryId == _state.selectedSubcategoryId) {
      return;
    }

    //--------------------------------------
    // Show chip selection immediately
    //--------------------------------------

    _setState(_state.copyWith(selectedSubcategoryId: subcategoryId));

    //--------------------------------------
    // All
    //--------------------------------------

    if (subcategoryId == null || subcategoryId == 1) {
      final result = await _repository.getCategoryProducts(
        categoryId.toString(),
      );

      if (result is Success<List<ProductSummaryModel>>) {
        _setState(
          _state.copyWith(
            state: ViewState.success,
            products: List.unmodifiable(result.data),
          ),
        );
      }

      return;
    }

    //--------------------------------------
    // Subcategory
    //--------------------------------------

    final result = await _repository.getProductsBySubcategory(
      subcategoryId.toString(),
    );

    if (result is Success<List<ProductSummaryModel>>) {
      _setState(
        _state.copyWith(
          state: ViewState.success,
          products: List.unmodifiable(result.data),
        ),
      );
    }
  }

  Future<void> refresh(int categoryId) async {
    await load(categoryId);
  }
}
