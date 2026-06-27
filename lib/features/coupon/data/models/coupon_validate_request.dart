class CouponValidateRequest {
  const CouponValidateRequest({
    required this.userId,
    required this.code,
    required this.cartTotal,
  });

  final int userId;

  final String code;

  final double cartTotal;

  Map<String, dynamic> toJson() {
    return {
      "userId": userId,
      "code": code.trim().toUpperCase(),
      "cartTotal": cartTotal,
    };
  }

  CouponValidateRequest copyWith({
    int? userId,
    String? code,
    double? cartTotal,
  }) {
    return CouponValidateRequest(
      userId: userId ?? this.userId,
      code: code ?? this.code,
      cartTotal: cartTotal ?? this.cartTotal,
    );
  }

  @override
  bool operator ==(Object other) {
    return other is CouponValidateRequest &&
        other.userId == userId &&
        other.code == code &&
        other.cartTotal == cartTotal;
  }

  @override
  int get hashCode =>
      Object.hash(
        userId,
        code,
        cartTotal,
      );
}