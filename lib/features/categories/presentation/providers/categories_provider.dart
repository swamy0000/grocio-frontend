import 'package:flutter/foundation.dart';

import 'package:grocio/core/enums/view_state.dart';
import 'package:grocio/core/network/api_result.dart';
import 'package:grocio/features/categories/data/repository/categories_repository.dart';
import 'package:grocio/features/categories/data/models/categories_response.dart';

import '../state/categories_state.dart';

class CategoriesProvider extends ChangeNotifier {
  CategoriesProvider({required CategoriesRepository repository})
    : _repository = repository;

  final CategoriesRepository _repository;

  CategoriesState _state = const CategoriesState();

  CategoriesState get state => _state;

  bool get isLoading => _state.state == ViewState.loading;

  bool get hasData => _state.categories.isNotEmpty;

  String? get errorMessage => _state.errorMessage;

  void _setState(CategoriesState value) {
    _state = value;
    notifyListeners();
  }

  void _setLoading() {
    _setState(_state.copyWith(state: ViewState.loading, errorMessage: null));
  }

  void _setSuccess(CategoriesResponse response) {
    _setState(
      _state.copyWith(
        state: ViewState.success,
        categories: List.unmodifiable(response.categories),
        errorMessage: null,
      ),
    );
  }

  void _setError(String message) {
    _setState(_state.copyWith(state: ViewState.error, errorMessage: message));
  }

  Future<void> loadCategories() async {
    _setLoading();

    final result = await _repository.getCategories();

    switch (result) {
      case Success<CategoriesResponse>():
        _setSuccess(result.data);
      case Failure<CategoriesResponse>():
        _setError(result.message);
    }
  }

  Future<void> refresh() async {
    await loadCategories();
  }

  void clear() {
    _setState(const CategoriesState());
  }
}
