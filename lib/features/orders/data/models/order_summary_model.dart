import 'package:intl/intl.dart';

class OrderSummaryModel {
  const OrderSummaryModel({
    required this.orderId,
    required this.userId,
    required this.deliveryAddressId,
    this.deliveryPartnerId,
    required this.itemTotal,
    required this.deliveryFee,
    required this.handlingCharge,
    required this.couponDiscount,
    required this.totalAmount,
    required this.paymentMethod,
    required this.paymentStatus,
    required this.status,
    required this.orderTime,
    required this.updatedAt,
    required this.deliveryOtp,
    this.deliveryLatitude,
    this.deliveryLongitude,
    required this.items,
  });

  final int orderId;

  final int userId;

  final int deliveryAddressId;

  final int? deliveryPartnerId;

  final double itemTotal;

  final double deliveryFee;

  final double handlingCharge;

  final double couponDiscount;

  final double totalAmount;

  final String paymentMethod;

  final String paymentStatus;

  final String status;

  final DateTime orderTime;

  final DateTime updatedAt;

  final String deliveryOtp;

  final double? deliveryLatitude;

  final double? deliveryLongitude;

  final List<OrderItemSummary> items;

  factory OrderSummaryModel.fromJson(
    Map<String, dynamic> json,
  ) {
    return OrderSummaryModel(
      orderId: json["orderId"] ?? 0,
      userId: json["userId"] ?? 0,
      deliveryAddressId: json["deliveryAddressId"] ?? 0,
      deliveryPartnerId: json["deliveryPartnerId"],
      itemTotal: (json["itemTotal"] as num?)?.toDouble() ?? 0,
      deliveryFee: (json["deliveryFee"] as num?)?.toDouble() ?? 0,
      handlingCharge:
          (json["handlingCharge"] as num?)?.toDouble() ?? 0,
      couponDiscount:
          (json["couponDiscount"] as num?)?.toDouble() ?? 0,
      totalAmount:
          (json["totalAmount"] as num?)?.toDouble() ?? 0,
      paymentMethod: json["paymentMethod"] ?? "",
      paymentStatus: json["paymentStatus"] ?? "",
      status: json["status"] ?? "",
      orderTime: DateTime.parse(
        json["orderTime"],
      ),
      updatedAt: DateTime.parse(
        json["updatedAt"],
      ),
      deliveryOtp: json["deliveryOtp"] ?? "",
      deliveryLatitude:
          (json["deliveryLatitude"] as num?)?.toDouble(),
      deliveryLongitude:
          (json["deliveryLongitude"] as num?)?.toDouble(),
      items:
          (json["items"] as List<dynamic>? ?? [])
              .map(
                (e) => OrderItemSummary.fromJson(
                  e,
                ),
              )
              .toList(),
    );
  }

  //----------------------------------------------------------
  // Convenience Getters
  //----------------------------------------------------------

  int get itemCount => items.length;

  String get orderNumber => "ORD-$orderId";

  String get formattedDate =>
      DateFormat("dd MMM yyyy").format(orderTime);

  String get formattedTime =>
      DateFormat("hh:mm a").format(orderTime);

  String get firstProductName =>
      items.isEmpty ? "" : items.first.productName;

  String get subtitle {
    if (items.isEmpty) {
      return "";
    }

    if (items.length == 1) {
      return firstProductName;
    }

    return "$firstProductName +${items.length - 1} more";
  }

  bool get hasLocation =>
      deliveryLatitude != null &&
      deliveryLongitude != null;

  bool get isPaid =>
      paymentStatus.toUpperCase() == "COMPLETED";
}

class OrderItemSummary {
  const OrderItemSummary({
    required this.id,
    required this.productId,
    required this.productName,
    this.imageUrl,
    required this.unit,
    required this.price,
    required this.oldPrice,
    required this.quantity,
    required this.rating,
    this.badge,
  });

  final int id;

  final int productId;

  final String productName;

  final String? imageUrl;

  final String unit;

  final double price;

  final double oldPrice;

  final int quantity;

  final double rating;

  final String? badge;

  factory OrderItemSummary.fromJson(
    Map<String, dynamic> json,
  ) {
    final product =
        json["product"] as Map<String, dynamic>;

    return OrderItemSummary(
      id: json["id"] ?? 0,
      productId: product["productId"] ?? 0,
      productName: product["name"] ?? "",
      imageUrl: product["imageUrl"],
      unit: product["unit"] ?? "",
      price:
          (json["priceAtThatTime"] as num?)?.toDouble() ??
              0,
      oldPrice:
          (product["oldPrice"] as num?)?.toDouble() ??
              0,
      quantity: json["quantity"] ?? 0,
      rating:
          (product["rating"] as num?)?.toDouble() ??
              0,
      badge: product["badge"],
    );
  }
}