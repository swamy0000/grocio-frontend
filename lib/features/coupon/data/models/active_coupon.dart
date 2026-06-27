class ActiveCoupon {
  const ActiveCoupon({
    required this.hasCoupon,
    this.couponCode,
  });

  final bool hasCoupon;

  final String? couponCode;

  factory ActiveCoupon.fromJson(
    Map<String, dynamic> json,
  ) {
    return ActiveCoupon(
      hasCoupon: json["hasCoupon"] ?? false,
      couponCode: json["couponCode"],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "hasCoupon": hasCoupon,
      "couponCode": couponCode,
    };
  }

  ActiveCoupon copyWith({
    bool? hasCoupon,
    String? couponCode,
  }) {
    return ActiveCoupon(
      hasCoupon: hasCoupon ?? this.hasCoupon,
      couponCode: couponCode ?? this.couponCode,
    );
  }

  //----------------------------------------------------------
  // Helpers
  //----------------------------------------------------------

  bool get isApplied =>
      hasCoupon &&
      couponCode != null &&
      couponCode!.trim().isNotEmpty;

  String get code =>
      couponCode ?? "";

  @override
  bool operator ==(Object other) {
    return other is ActiveCoupon &&
        other.hasCoupon == hasCoupon &&
        other.couponCode == couponCode;
  }

  @override
  int get hashCode =>
      Object.hash(
        hasCoupon,
        couponCode,
      );
}