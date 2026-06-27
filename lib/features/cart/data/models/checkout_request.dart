class CheckoutRequest {
  final int userId;

  final int addressId;

  final String paymentMethod;

  const CheckoutRequest({
    required this.userId,
    required this.addressId,
    required this.paymentMethod,
  });

  Map<String, dynamic> toJson() {
    return {
      "userId": userId,
      "addressId": addressId,
      "paymentMethod": paymentMethod,
    };
  }
}