import 'order_summary_model.dart';

class OrderDetailsModel extends OrderSummaryModel {
  const OrderDetailsModel({
    required super.orderId,
    required super.userId,
    required super.deliveryAddressId,
    super.deliveryPartnerId,
    required super.itemTotal,
    required super.deliveryFee,
    required super.handlingCharge,
    required super.couponDiscount,
    required super.totalAmount,
    required super.paymentMethod,
    required super.paymentStatus,
    required super.status,
    required super.orderTime,
    required super.updatedAt,
    required super.deliveryOtp,
    super.deliveryLatitude,
    super.deliveryLongitude,
    required super.items,
  });

  factory OrderDetailsModel.fromJson(Map<String, dynamic> json) {
    final summary = OrderSummaryModel.fromJson(json);

    return OrderDetailsModel(
      orderId: summary.orderId,
      userId: summary.userId,
      deliveryAddressId: summary.deliveryAddressId,
      deliveryPartnerId: summary.deliveryPartnerId,
      itemTotal: summary.itemTotal,
      deliveryFee: summary.deliveryFee,
      handlingCharge: summary.handlingCharge,
      couponDiscount: summary.couponDiscount,
      totalAmount: summary.totalAmount,
      paymentMethod: summary.paymentMethod,
      paymentStatus: summary.paymentStatus,
      status: summary.status,
      orderTime: summary.orderTime,
      updatedAt: summary.updatedAt,
      deliveryOtp: summary.deliveryOtp,
      deliveryLatitude: summary.deliveryLatitude,
      deliveryLongitude: summary.deliveryLongitude,
      items: summary.items,
    );
  }

  //----------------------------------------------------------
  // Convenience Getters
  //----------------------------------------------------------

  double get grandTotal => totalAmount;

  bool get hasDeliveryPartner => deliveryPartnerId != null;

  bool get hasOtp => deliveryOtp.isNotEmpty;

  String get formattedOrderDate {
    final d = orderTime;

    return "${d.day.toString().padLeft(2, '0')}/"
        "${d.month.toString().padLeft(2, '0')}/"
        "${d.year}";
  }
}
