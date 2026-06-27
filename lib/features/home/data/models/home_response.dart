import 'banner_model.dart';
import 'category_model.dart';
import 'section_model.dart';

class HomeResponse {
  final bool success;
  final List<BannerModel> banners;
  final List<CategoryModel> categories;
  final List<SectionModel> sections;

  const HomeResponse({
    required this.success,
    required this.banners,
    required this.categories,
    required this.sections,
  });

  factory HomeResponse.fromJson(Map<String, dynamic> json) {
    return HomeResponse(
      success: json['success'] ?? false,
      banners: (json['banners'] as List<dynamic>? ?? [])
          .map((e) => BannerModel.fromJson(e))
          .toList(),
      categories: (json['categories'] as List<dynamic>? ?? [])
          .map((e) => CategoryModel.fromJson(e))
          .toList(),
      sections: (json['sections'] as List<dynamic>? ?? [])
          .map((e) => SectionModel.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'banners': banners.map((e) => e.toJson()).toList(),
      'categories': categories.map((e) => e.toJson()).toList(),
      'sections': sections.map((e) => e.toJson()).toList(),
    };
  }
}