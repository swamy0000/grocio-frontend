import '../../../../shared/models/product_model.dart';

class SectionModel {
  final int sectionId;
  final String code;
  final String title;
  final String subtitle;
  final String layoutType;
  final List<ProductModel> products;

  const SectionModel({
    required this.sectionId,
    required this.code,
    required this.title,
    required this.subtitle,
    required this.layoutType,
    required this.products,
  });

  factory SectionModel.fromJson(Map<String, dynamic> json) {
    return SectionModel(
      sectionId: json['sectionId'] ?? 0,
      code: json['code'] ?? '',
      title: json['title'] ?? '',
      subtitle: json['subtitle'] ?? '',
      layoutType: json['layoutType'] ?? '',
      products: (json['products'] as List<dynamic>? ?? [])
          .map((e) => ProductModel.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'sectionId': sectionId,
      'code': code,
      'title': title,
      'subtitle': subtitle,
      'layoutType': layoutType,
      'products': products.map((e) => e.toJson()).toList(),
    };
  }
}