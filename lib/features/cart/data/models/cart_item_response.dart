class CartItemResponse {
  final int id;

  final String name;

  final double price;

  final String qty;

  final String? img;

  final int qtyCount;

  final int availableStock;

  final bool isAvailable;

  const CartItemResponse({
    required this.id,
    required this.name,
    required this.price,
    required this.qty,
    required this.img,
    required this.qtyCount,
    required this.availableStock,
    required this.isAvailable,
  });

  factory CartItemResponse.fromJson(Map<String, dynamic> json) {
    return CartItemResponse(
      id: json["id"] ?? 0,

      name: json["name"] ?? "",

      price: (json["price"] as num?)?.toDouble() ?? 0,

      qty: json["qty"] ?? "",

      img: json["img"],

      qtyCount: json["qty_count"] ?? 0,

      availableStock: json["availableStock"] ?? 0,

      isAvailable: json["isAvailable"] ?? true,
    );
  }
}
