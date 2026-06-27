class SubcategoryModel {
  final int id;
  final String name;
  final int? productCount;

  const SubcategoryModel({
    required this.id,
    required this.name,
    this.productCount,
  });

  factory SubcategoryModel.fromJson(Map<String, dynamic> json) {
    return SubcategoryModel(
      id: json['id'] ?? json['subcategoryId'] ?? 0,
      name: json['name'] ?? json['title'] ?? '',
      productCount: json['productCount'] as int? ?? json['count'] as int?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      if (productCount != null) 'productCount': productCount,
    };
  }
}
