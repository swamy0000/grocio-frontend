class PaymentVerificationResponse {
  const PaymentVerificationResponse({
    required this.verified,
    required this.paymentReference,
    required this.paymentStatus,
    required this.message,
  });

  final bool verified;
  final String paymentReference;
  final String paymentStatus;
  final String message;

  factory PaymentVerificationResponse.fromJson(
    Map<String, dynamic> json,
  ) {
    return PaymentVerificationResponse(
      verified: json["verified"] ?? false,
      paymentReference:
          json["paymentReference"] ?? "",
      paymentStatus:
          json["paymentStatus"] ?? "",
      message: json["message"] ?? "",
    );
  }
}