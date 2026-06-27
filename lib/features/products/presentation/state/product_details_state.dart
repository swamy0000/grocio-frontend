import 'package:grocio/core/enums/view_state.dart';

import '../../data/models/product_details_model.dart';

class ProductDetailsState {
  final ViewState state;
  final ProductDetailsModel? productDetails;
  final String? errorMessage;

  const ProductDetailsState({
    this.state = ViewState.idle,
    this.productDetails,
    this.errorMessage,
  });

  bool get hasData => productDetails != null;

  ProductDetailsState copyWith({
    ViewState? state,
    ProductDetailsModel? productDetails,
    String? errorMessage,
  }) {
    return ProductDetailsState(
      state: state ?? this.state,
      productDetails: productDetails ?? this.productDetails,
      errorMessage: errorMessage,
    );
  }
}
