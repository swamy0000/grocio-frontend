 import 'package:flutter/material.dart';

extension OrderStatusExtension on String {
  bool get showOtp =>
      this == "PACKED" ||
      this == "OUT_FOR_DELIVERY";

  bool get canTrack =>
      this == "CONFIRMED" ||
      this == "PACKED" ||
      this == "OUT_FOR_DELIVERY";

  bool get canReorder =>
      this == "DELIVERED";

  bool get isActive =>
      this != "DELIVERED" &&
      this != "CANCELLED";

  String get displayName {
    switch (this) {
      case "CONFIRMED":
        return "Confirmed";

      case "PACKED":
        return "Packed";

      case "OUT_FOR_DELIVERY":
        return "Out for Delivery";

      case "DELIVERED":
        return "Delivered";

      case "CANCELLED":
        return "Cancelled";

      default:
        return this;
    }
  }

  IconData get icon {
    switch (this) {
      case "CONFIRMED":
        return Icons.check_circle_outline;

      case "PACKED":
        return Icons.inventory_2_outlined;

      case "OUT_FOR_DELIVERY":
        return Icons.local_shipping_outlined;

      case "DELIVERED":
        return Icons.task_alt;

      case "CANCELLED":
        return Icons.cancel_outlined;

      default:
        return Icons.shopping_bag_outlined;
    }
  }

  Color color(BuildContext context) {
    switch (this) {
      case "CONFIRMED":
        return Colors.blue;

      case "PACKED":
        return Colors.deepPurple;

      case "OUT_FOR_DELIVERY":
        return Colors.orange;

      case "DELIVERED":
        return Colors.green;

      case "CANCELLED":
        return Colors.red;

      default:
        return Theme.of(context).colorScheme.primary;
    }
  }

  double get progress {
    switch (this) {
      case "CONFIRMED":
        return .25;

      case "PACKED":
        return .55;

      case "OUT_FOR_DELIVERY":
        return .85;

      case "DELIVERED":
        return 1;

      default:
        return 0;
    }
  }
}