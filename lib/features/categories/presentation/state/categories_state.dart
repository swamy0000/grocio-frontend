import 'package:grocio/core/enums/view_state.dart';
import 'package:grocio/features/home/data/models/category_model.dart';

class CategoriesState {
  final ViewState state;
  final List<CategoryModel> categories;
  final String? errorMessage;

  const CategoriesState({
    this.state = ViewState.idle,
    this.categories = const [],
    this.errorMessage,
  });

  CategoriesState copyWith({
    ViewState? state,
    List<CategoryModel>? categories,
    String? errorMessage,
  }) {
    return CategoriesState(
      state: state ?? this.state,
      categories: categories ?? this.categories,
      errorMessage: errorMessage,
    );
  }
}
