class ProductModel {
  final int id;

  final String name;

  final double price;

  final double oldPrice;

  final String unit;

  final String? imageUrl;

  final String? badge;

  final double rating;

  final bool isAvailable;

  final int availableStock;

  final String? brand;

  const ProductModel({
    required this.id,
    required this.name,
    required this.price,
    required this.oldPrice,
    required this.unit,
    this.imageUrl,
    this.badge,
    required this.rating,
    this.isAvailable = true,
    this.availableStock = 0,
    this.brand,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json["productId"] ?? json["id"] ?? 0,

      name: json["name"] ?? "",

      price: (json["price"] as num?)?.toDouble() ?? 0,

      oldPrice: (json["oldPrice"] as num?)?.toDouble() ?? 0,

      unit: json["unit"] ?? json["qty"] ?? "",

      imageUrl: json["imageUrl"] ?? json["img"],

      badge: json["badge"],

      rating: (json["rating"] as num?)?.toDouble() ?? 0,

      availableStock: json["availableStock"] ?? 0,

      isAvailable: json["isAvailable"] ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "price": price,
      "oldPrice": oldPrice,
      "unit": unit,
      "imageUrl": imageUrl,
      "badge": badge,
      "rating": rating,
      "availableStock": availableStock,
      "isAvailable": isAvailable,
    };
  }

  ProductModel copyWith({
    int? id,
    String? name,
    double? price,
    double? oldPrice,
    String? unit,
    String? imageUrl,
    String? badge,
    double? rating,
    bool? isAvailable,
    int? availableStock,
    String? brand,
  }) {
    return ProductModel(
      id: id ?? this.id,
      name: name ?? this.name,
      price: price ?? this.price,
      oldPrice: oldPrice ?? this.oldPrice,
      unit: unit ?? this.unit,
      imageUrl: imageUrl ?? this.imageUrl,
      badge: badge ?? this.badge,
      rating: rating ?? this.rating,
      isAvailable: isAvailable ?? this.isAvailable,
      availableStock: availableStock ?? this.availableStock,
      brand: brand ?? this.brand,
    );
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        other is ProductModel &&
            runtimeType == other.runtimeType &&
            id == other.id;
  }

  @override
  int get hashCode => id.hashCode;
}
