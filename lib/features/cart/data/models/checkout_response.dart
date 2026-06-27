class CheckoutResponse {
  final String orderNumber;

  final String paymentReference;

  final double payableAmount;

  final String paymentStatus;

  final String? gatewayOrderId;

  final String paymentGateway;

  final String currency;

  final String? razorpayKeyId;

  const CheckoutResponse({
    required this.orderNumber,
    required this.paymentReference,
    required this.payableAmount,
    required this.paymentStatus,
    required this.gatewayOrderId,
    required this.paymentGateway,
    required this.currency,
    required this.razorpayKeyId,
  });

  factory CheckoutResponse.fromJson(
    Map<String, dynamic> json,
  ) {
    return CheckoutResponse(
      orderNumber:
          json["orderNumber"] ?? "",

      paymentReference:
          json["paymentReference"] ?? "",

      payableAmount:
          (json["payableAmount"] as num?)
                  ?.toDouble() ??
              0,

      paymentStatus:
          json["paymentStatus"] ?? "",

      gatewayOrderId:
          json["gatewayOrderId"],

      paymentGateway:
          json["paymentGateway"] ?? "",

      currency:
          json["currency"] ?? "INR",

      razorpayKeyId:
          json["razorpayKeyId"],
    );
  }
}