import 'package:flutter/foundation.dart';

import 'package:grocio/core/enums/view_state.dart';
import 'package:grocio/core/network/api_result.dart';

import '../../data/models/product_details_model.dart';
import '../../data/repository/products_repository.dart';
import '../state/product_details_state.dart';

class ProductDetailsProvider extends ChangeNotifier {
  ProductDetailsProvider({required ProductsRepository repository})
    : _repository = repository;

  final ProductsRepository _repository;

  ProductDetailsState _state = const ProductDetailsState();

  ProductDetailsState get state => _state;

  bool get isLoading => _state.state == ViewState.loading;

  bool get hasData => _state.hasData;

  String? get errorMessage => _state.errorMessage;

  ProductDetailsModel? get productDetails => _state.productDetails;

  void _setState(ProductDetailsState value) {
    _state = value;
    notifyListeners();
  }

  void _setLoading() {
    _setState(_state.copyWith(state: ViewState.loading, errorMessage: null));
  }

  void _setSuccess(ProductDetailsModel details) {
    _setState(
      _state.copyWith(
        state: ViewState.success,
        productDetails: details,
        errorMessage: null,
      ),
    );
  }

  void _setError(String message) {
    _setState(_state.copyWith(state: ViewState.error, errorMessage: message));
  }

  Future<void> load(String productId) async {
    _setLoading();

    final result = await _repository.getProductDetails(productId);

    if (result is Failure<ProductDetailsModel>) {
      _setError(result.message);
      return;
    }

    if (result is! Success<ProductDetailsModel>) {
      _setError('Unexpected response from product API.');
      return;
    }

    _setSuccess(result.data);
  }

  Future<void> refresh(String productId) async {
    await load(productId);
  }
}
