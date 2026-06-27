class CouponValidateResponse {
  const CouponValidateResponse({
    required this.success,
    required this.message,
    required this.couponCode,
    required this.discountAmount,
    required this.finalAmount,
  });

  final bool success;

  final String message;

  final String couponCode;

  final double discountAmount;

  final double finalAmount;

  factory CouponValidateResponse.fromJson(
    Map<String, dynamic> json,
  ) {
    return CouponValidateResponse(
      success: json["success"] ?? false,

      message: json["message"] ?? "",

      couponCode: json["couponCode"] ?? "",

      discountAmount:
          (json["discountAmount"] as num?)
                  ?.toDouble() ??
              0,

      finalAmount:
          (json["finalAmount"] as num?)
                  ?.toDouble() ??
              0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "success": success,
      "message": message,
      "couponCode": couponCode,
      "discountAmount": discountAmount,
      "finalAmount": finalAmount,
    };
  }

  CouponValidateResponse copyWith({
    bool? success,
    String? message,
    String? couponCode,
    double? discountAmount,
    double? finalAmount,
  }) {
    return CouponValidateResponse(
      success: success ?? this.success,
      message: message ?? this.message,
      couponCode: couponCode ?? this.couponCode,
      discountAmount:
          discountAmount ?? this.discountAmount,
      finalAmount:
          finalAmount ?? this.finalAmount,
    );
  }

  //----------------------------------------------------------
  // Helpers
  //----------------------------------------------------------

  bool get hasDiscount =>
      discountAmount > 0;

  bool get hasCoupon =>
      couponCode.trim().isNotEmpty;

  String get formattedDiscount =>
      "₹${discountAmount.toStringAsFixed(0)}";

  String get formattedFinalAmount =>
      "₹${finalAmount.toStringAsFixed(0)}";

  @override
  bool operator ==(Object other) {
    return other is CouponValidateResponse &&
        other.couponCode == couponCode &&
        other.finalAmount == finalAmount &&
        other.discountAmount ==
            discountAmount;
  }

  @override
  int get hashCode => Object.hash(
        couponCode,
        discountAmount,
        finalAmount,
      );
}