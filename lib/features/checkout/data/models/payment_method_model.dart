class PaymentMethodModel {
  const PaymentMethodModel({
    required this.id,
    required this.code,
    required this.name,
    required this.icon,
    required this.displayOrder,
    required this.enabled,
    required this.comingSoon,
  });

  final int id;
  final String code;
  final String name;
  final String icon;
  final int displayOrder;
  final bool enabled;
  final bool comingSoon;

  factory PaymentMethodModel.fromJson(
    Map<String, dynamic> json,
  ) {
    return PaymentMethodModel(
      id: json["id"] ?? 0,
      code: json["code"] ?? "",
      name: json["name"] ?? "",
      icon: json["icon"] ?? "",
      displayOrder: json["displayOrder"] ?? 0,
      enabled: json["enabled"] ?? false,
      comingSoon: json["comingSoon"] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "code": code,
      "name": name,
      "icon": icon,
      "displayOrder": displayOrder,
      "enabled": enabled,
      "comingSoon": comingSoon,
    };
  }

  bool get isAvailable =>
      enabled && !comingSoon;

  PaymentMethodModel copyWith({
    int? id,
    String? code,
    String? name,
    String? icon,
    int? displayOrder,
    bool? enabled,
    bool? comingSoon,
  }) {
    return PaymentMethodModel(
      id: id ?? this.id,
      code: code ?? this.code,
      name: name ?? this.name,
      icon: icon ?? this.icon,
      displayOrder:
          displayOrder ?? this.displayOrder,
      enabled: enabled ?? this.enabled,
      comingSoon:
          comingSoon ?? this.comingSoon,
    );
  }
}