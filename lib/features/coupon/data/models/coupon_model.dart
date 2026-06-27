class CouponModel {
  const CouponModel({
    required this.code,
    required this.title,
    required this.description,
    required this.discountType,
    required this.discountValue,
    required this.minimumOrderAmount,
    required this.applicable,
    this.reason,
  });

  final String code;

  final String title;

  final String description;

  /// FLAT / PERCENT
  final String discountType;

  final double discountValue;

  final double minimumOrderAmount;

  final bool applicable;

  final String? reason;

  factory CouponModel.fromJson(
    Map<String, dynamic> json,
  ) {
    return CouponModel(
      code: json["code"] ?? "",

      title: json["title"] ?? "",

      description:
          json["description"] ?? "",

      discountType:
          json["discountType"] ?? "FLAT",

      discountValue:
          (json["discountValue"] as num?)
              ?.toDouble() ??
          0,

      minimumOrderAmount:
          (json["minimumOrderAmount"]
                      as num?)
                  ?.toDouble() ??
              0,

      applicable:
          json["applicable"] ?? false,

      reason: json["reason"],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "code": code,
      "title": title,
      "description": description,
      "discountType": discountType,
      "discountValue": discountValue,
      "minimumOrderAmount":
          minimumOrderAmount,
      "applicable": applicable,
      "reason": reason,
    };
  }

  CouponModel copyWith({
    String? code,
    String? title,
    String? description,
    String? discountType,
    double? discountValue,
    double? minimumOrderAmount,
    bool? applicable,
    String? reason,
  }) {
    return CouponModel(
      code: code ?? this.code,
      title: title ?? this.title,
      description:
          description ?? this.description,
      discountType:
          discountType ?? this.discountType,
      discountValue:
          discountValue ??
              this.discountValue,
      minimumOrderAmount:
          minimumOrderAmount ??
              this.minimumOrderAmount,
      applicable:
          applicable ?? this.applicable,
      reason: reason ?? this.reason,
    );
  }

  //----------------------------------------------------------
  // Helpers
  //----------------------------------------------------------

  bool get isPercentage =>
      discountType.toUpperCase() ==
      "PERCENT";

  bool get isFlat =>
      discountType.toUpperCase() ==
      "FLAT";

  String get displayDiscount {
    if (isPercentage) {
      return "${discountValue.toStringAsFixed(0)}% OFF";
    }

    return "₹${discountValue.toStringAsFixed(0)} OFF";
  }

  @override
  bool operator ==(
    Object other,
  ) {
    return other is CouponModel &&
        other.code == code;
  }

  @override
  int get hashCode =>
      code.hashCode;
}