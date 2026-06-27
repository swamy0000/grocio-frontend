import '../../../../shared/models/product_model.dart';
import 'product_summary_model.dart';

class ProductDetailsModel {
  final int id;
  final String name;
  final String? imageUrl;
  final double price;
  final double oldPrice;
  final String unit;
  final String? badge;
  final double rating;
  final bool isAvailable;
  final int availableStock;
  final String description;
  final String shelfLife;
  final String countryOfOrigin;
  final List<ProductSummaryModel> relatedProducts;

  const ProductDetailsModel({
    required this.id,
    required this.name,
    this.imageUrl,
    required this.price,
    required this.oldPrice,
    required this.unit,
    this.badge,
    required this.rating,
    required this.isAvailable,
    required this.availableStock,
    required this.description,
    required this.shelfLife,
    required this.countryOfOrigin,
    required this.relatedProducts,
  });

  factory ProductDetailsModel.fromJson(Map<String, dynamic> json) {
    return ProductDetailsModel(
      id: json['productId'] ?? json['id'] ?? 0,
      name: json['name'] ?? '',
      imageUrl: json['imageUrl'] ?? json['img'] ?? json['image'] ?? null,
      price: (json['price'] as num?)?.toDouble() ?? 0,
      oldPrice: (json['oldPrice'] as num?)?.toDouble() ?? 0,
      unit: json['unit'] ?? json['qty'] ?? '',
      badge: json['badge'] ?? json['label'],
      rating: (json['rating'] as num?)?.toDouble() ?? 0,
      isAvailable: json['isAvailable'] ?? true,
      availableStock: json['availableStock'] ?? json['stock'] ?? 0,
      description: json['description'] ?? json['details'] ?? '',
      shelfLife: json['shelfLife'] ?? json['shelf_life'] ?? '',
      countryOfOrigin:
          json['countryOfOrigin'] ?? json['country_of_origin'] ?? '',
      relatedProducts: (json['relatedProducts'] as List<dynamic>? ?? [])
          .cast<Map<String, dynamic>>()
          .map(ProductSummaryModel.fromJson)
          .toList(),
    );
  }

  ProductModel toProductModel() {
    return ProductModel(
      id: id,
      name: name,
      price: price,
      oldPrice: oldPrice,
      unit: unit,
      imageUrl: imageUrl,
      badge: badge,
      rating: rating,
      isAvailable: isAvailable,
      availableStock: availableStock,
    );
  }
}
