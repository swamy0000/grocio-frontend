class CartSummary {
  final double subtotal;

  final double discount;

  final double deliveryCharge;

  final double total;

  const CartSummary({
    required this.subtotal,
    required this.discount,
    required this.deliveryCharge,
    required this.total,
  });

  factory CartSummary.fromJson(
    Map<String, dynamic> json,
  ) {
    return CartSummary(
      subtotal:
          (json["subtotal"] as num?)
                  ?.toDouble() ??
              0,

      discount:
          (json["discount"] as num?)
                  ?.toDouble() ??
              0,

      deliveryCharge:
          (json["deliveryCharge"] as num?)
                  ?.toDouble() ??
              0,

      total:
          (json["total"] as num?)
                  ?.toDouble() ??
              0,
    );
  }
}