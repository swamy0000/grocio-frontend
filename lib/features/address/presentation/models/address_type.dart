import 'package:flutter/material.dart';

enum AddressType {
  home,
  office,
  other,
}

extension AddressTypeExtension on AddressType {
  String get value {
    switch (this) {
      case AddressType.home:
        return "Home";

      case AddressType.office:
        return "Office";

      case AddressType.other:
        return "Other";
    }
  }

  String get label => value;

  IconData get icon {
    switch (this) {
      case AddressType.home:
        return Icons.home_rounded;

      case AddressType.office:
        return Icons.business_rounded;

      case AddressType.other:
        return Icons.location_on_rounded;
    }
  }

  Color get color {
    switch (this) {
      case AddressType.home:
        return Colors.green;

      case AddressType.office:
        return Colors.blue;

      case AddressType.other:
        return Colors.orange;
    }
  }

  static AddressType fromString(
    String? value,
  ) {
    switch (value?.toLowerCase()) {
      case "office":
        return AddressType.office;

      case "other":
        return AddressType.other;

      case "home":
      default:
        return AddressType.home;
    }
  }
}