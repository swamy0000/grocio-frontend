class CartValidationResponse {
  final bool canProceed;
  final String message;
  final List<int> outOfStockItems;

  const CartValidationResponse({
    required this.canProceed,
    required this.message,
    required this.outOfStockItems,
  });

  factory CartValidationResponse.fromJson(
    Map<String, dynamic> json,
  ) {
    return CartValidationResponse(
      canProceed: json["canProceed"] ?? false,
      message: json["message"] ?? "",
      outOfStockItems:
          json["outOfStockItems"] == null
              ? []
              : List<int>.from(
                  json["outOfStockItems"],
                ),
    );
  }
}