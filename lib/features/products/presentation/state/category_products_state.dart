import 'package:grocio/core/enums/view_state.dart';
import '../../data/models/product_summary_model.dart';
import '../../data/models/subcategory_model.dart';

class CategoryProductsState {
  final ViewState state;
  final List<SubcategoryModel> subcategories;
  final List<ProductSummaryModel> products;
  final int? selectedSubcategoryId;
  final String? errorMessage;

  const CategoryProductsState({
    this.state = ViewState.idle,
    this.subcategories = const [],
    this.products = const [],
    this.selectedSubcategoryId,
    this.errorMessage,
  });

  bool get hasData => subcategories.isNotEmpty || products.isNotEmpty;

  CategoryProductsState copyWith({
    ViewState? state,
    List<SubcategoryModel>? subcategories,
    List<ProductSummaryModel>? products,
    Object? selectedSubcategoryId = _sentinel,
    String? errorMessage,
  }) {
    return CategoryProductsState(
      state: state ?? this.state,
      subcategories: subcategories ?? this.subcategories,
      products: products ?? this.products,
      selectedSubcategoryId: identical(selectedSubcategoryId, _sentinel)
          ? this.selectedSubcategoryId
          : selectedSubcategoryId as int?,
      errorMessage: errorMessage,
    );
  }

  static const _sentinel = Object();
}
