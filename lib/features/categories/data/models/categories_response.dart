import 'package:grocio/features/home/data/models/category_model.dart';

class CategoriesResponse {
  final bool success;
  final List<CategoryModel> categories;

  const CategoriesResponse({required this.success, required this.categories});

  factory CategoriesResponse.fromJson(dynamic json) {
    if (json is List) {
      return CategoriesResponse(
        success: true,
        categories: json
            .cast<Map<String, dynamic>>()
            .map(CategoryModel.fromJson)
            .toList(),
      );
    }

    if (json is Map<String, dynamic>) {
      return CategoriesResponse(
        success: json['success'] == null ? true : json['success'] as bool,
        categories: (json['categories'] as List<dynamic>? ?? [])
            .cast<Map<String, dynamic>>()
            .map(CategoryModel.fromJson)
            .toList(),
      );
    }

    return const CategoriesResponse(success: false, categories: []);
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'categories': categories.map((category) => category.toJson()).toList(),
    };
  }
}
