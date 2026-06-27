import 'package:flutter/material.dart';

class OrderStatusValues {
  static const String pendingPayment = "PENDING_PAYMENT";
  static const String confirmed = "CONFIRMED";
  static const String packed = "PACKED";
  static const String outForDelivery = "OUT_FOR_DELIVERY";
  static const String delivered = "DELIVERED";
  static const String cancelled = "CANCELLED";
  static const String failed = "FAILED";
}

extension OrderStatusExtension on String {
  //----------------------------------------------------------
  // Display Name
  //----------------------------------------------------------

  String get displayName {
    switch (this) {
      case OrderStatusValues.pendingPayment:
        return "Pending Payment";

      case OrderStatusValues.confirmed:
        return "Confirmed";

      case OrderStatusValues.packed:
        return "Packed";

      case OrderStatusValues.outForDelivery:
        return "Out for Delivery";

      case OrderStatusValues.delivered:
        return "Delivered";

      case OrderStatusValues.cancelled:
        return "Cancelled";

      case OrderStatusValues.failed:
        return "Failed";

      default:
        return this;
    }
  }

  //----------------------------------------------------------
  // Color
  //----------------------------------------------------------

  Color get color {
    switch (this) {
      case OrderStatusValues.pendingPayment:
        return Colors.orange;

      case OrderStatusValues.confirmed:
        return Colors.blue;

      case OrderStatusValues.packed:
        return Colors.deepPurple;

      case OrderStatusValues.outForDelivery:
        return Colors.indigo;

      case OrderStatusValues.delivered:
        return Colors.green;

      case OrderStatusValues.cancelled:
        return Colors.grey;

      case OrderStatusValues.failed:
        return Colors.red;

      default:
        return Colors.black54;
    }
  }

  //----------------------------------------------------------
  // Icon
  //----------------------------------------------------------

  IconData get icon {
    switch (this) {
      case OrderStatusValues.pendingPayment:
        return Icons.payment;

      case OrderStatusValues.confirmed:
        return Icons.check_circle_outline;

      case OrderStatusValues.packed:
        return Icons.inventory_2_outlined;

      case OrderStatusValues.outForDelivery:
        return Icons.local_shipping_outlined;

      case OrderStatusValues.delivered:
        return Icons.task_alt;

      case OrderStatusValues.cancelled:
        return Icons.cancel_outlined;

      case OrderStatusValues.failed:
        return Icons.error_outline;

      default:
        return Icons.shopping_bag_outlined;
    }
  }

  //----------------------------------------------------------
  // Progress
  //----------------------------------------------------------

  double get progress {
    switch (this) {
      case OrderStatusValues.pendingPayment:
        return .10;

      case OrderStatusValues.confirmed:
        return .35;

      case OrderStatusValues.packed:
        return .65;

      case OrderStatusValues.outForDelivery:
        return .90;

      case OrderStatusValues.delivered:
        return 1.0;

      default:
        return 0;
    }
  }

  //----------------------------------------------------------
  // Active Order
  //----------------------------------------------------------

  bool get isActive {
    return this == OrderStatusValues.confirmed ||
        this == OrderStatusValues.packed ||
        this == OrderStatusValues.outForDelivery ||
        this == OrderStatusValues.pendingPayment;
  }

  //----------------------------------------------------------
  // Completed
  //----------------------------------------------------------

  bool get isDelivered {
    return this == OrderStatusValues.delivered;
  }

  //----------------------------------------------------------
  // Cancelled
  //----------------------------------------------------------

  bool get isCancelled {
    return this == OrderStatusValues.cancelled ||
        this == OrderStatusValues.failed;
  }

  //----------------------------------------------------------
  // Show OTP
  //----------------------------------------------------------

  bool get showOtp {
    return this == OrderStatusValues.confirmed ||
        this == OrderStatusValues.packed ||
        this == OrderStatusValues.outForDelivery;
  }

  //----------------------------------------------------------
  // Allow Buy Again
  //----------------------------------------------------------

  bool get canReorder {
    return this == OrderStatusValues.delivered;
  }

  //----------------------------------------------------------
  // Allow Track
  //----------------------------------------------------------

  bool get canTrack {
    return isActive;
  }
}