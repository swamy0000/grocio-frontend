import 'package:flutter/material.dart';

import '../../data/models/address_model.dart';

import '../models/address_type.dart';

class AddressFormController {
  AddressFormController();

  //----------------------------------------------------------
  // Form Key
  //----------------------------------------------------------

  final formKey = GlobalKey<FormState>();

  //----------------------------------------------------------
  // Controllers
  //----------------------------------------------------------

  final receiverNameController = TextEditingController();

  final receiverPhoneController = TextEditingController();

  final flatController = TextEditingController();

  final landmarkController = TextEditingController();

  //----------------------------------------------------------
  // Address Type
  //----------------------------------------------------------

  AddressType selectedType = AddressType.home;

  //----------------------------------------------------------
  // Address Information
  //----------------------------------------------------------

  String formattedAddress = "";

  String city = "";

  String state = "";

  String pincode = "";

  String? placeId;

  double latitude = 0;

  double longitude = 0;

  bool isDefault = false;

  //----------------------------------------------------------
  // Helpers
  //----------------------------------------------------------

  //----------------------------------------------------------
  // Helpers
  //----------------------------------------------------------

  String get title => selectedType.value;

  bool get hasLocation => latitude != 0 && longitude != 0;

  bool get hasAddress => formattedAddress.trim().isNotEmpty;

  bool get canSave => hasLocation && formKey.currentState?.validate() == true;

  //----------------------------------------------------------
  // Edit Existing Address
  //----------------------------------------------------------

  void setAddress(AddressModel address) {
    selectedType = AddressTypeExtension.fromString(address.title);

    receiverNameController.text = address.receiverName;

    receiverPhoneController.text = address.receiverPhone;

    flatController.text = address.flatNo;

    landmarkController.text = address.landmark;

    formattedAddress = address.formattedAddress;

    city = address.city;

    state = address.state;

    pincode = address.pincode;

    latitude = address.latitude;

    longitude = address.longitude;

    isDefault = address.isDefault;
  }

  //----------------------------------------------------------
  // Update Location
  //----------------------------------------------------------

  void setLocation({
    required String address,
    required String city,
    required String state,
    required String pincode,
    required double latitude,
    required double longitude,
    String? placeId,
  }) {
    formattedAddress = address;

    this.city = city;

    this.state = state;

    this.pincode = pincode;

    this.latitude = latitude;

    this.longitude = longitude;

    this.placeId = placeId;
  }

  //----------------------------------------------------------
  // Validation
  //----------------------------------------------------------

  bool validate() {
    final valid = formKey.currentState?.validate() ?? false;

    if (!valid) {
      return false;
    }

    if (!hasLocation) {
      return false;
    }

    return true;
  }

  //----------------------------------------------------------
  // Reset
  //----------------------------------------------------------

  void clear() {
    receiverNameController.clear();

    receiverPhoneController.clear();

    flatController.clear();

    landmarkController.clear();

    selectedType = AddressType.home;

    formattedAddress = "";

    city = "";

    state = "";

    pincode = "";

    placeId = null;

    latitude = 0;

    longitude = 0;

    isDefault = false;
  }

  //----------------------------------------------------------
  // Dispose
  //----------------------------------------------------------

  void dispose() {
    receiverNameController.dispose();

    receiverPhoneController.dispose();

    flatController.dispose();

    landmarkController.dispose();
  }
}
