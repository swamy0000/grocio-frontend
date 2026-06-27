import '../../../../shared/models/product_model.dart';

class ProductSummaryModel {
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

  const ProductSummaryModel({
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
  });

  factory ProductSummaryModel.fromJson(Map<String, dynamic> json) {
    return ProductSummaryModel(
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
