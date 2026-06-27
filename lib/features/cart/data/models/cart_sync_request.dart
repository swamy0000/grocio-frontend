class CartSyncRequest {
  const CartSyncRequest({
    required this.id,
    required this.qtyCount,
  });

  final int id;
  final int qtyCount;

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "qty_count": qtyCount,
    };
  }
}