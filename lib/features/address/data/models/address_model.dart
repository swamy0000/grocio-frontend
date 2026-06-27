class AddressModel {
  const AddressModel({
    required this.addressId,
    required this.userId,
    required this.title,
    required this.flatNo,
    required this.formattedAddress,
    required this.city,
    required this.state,
    required this.landmark,
    required this.pincode,
    required this.latitude,
    required this.longitude,
    required this.receiverName,
    required this.receiverPhone,
    required this.isDefault,
  });

  final int addressId;

  final int userId;

  final String title;

  final String flatNo;

  final String formattedAddress;

  final String city;

  final String state;

  final String landmark;

  final String pincode;

  final double latitude;

  final double longitude;

  final String receiverName;

  final String receiverPhone;

  final bool isDefault;

  factory AddressModel.fromJson(Map<String, dynamic> json) {
    return AddressModel(
      addressId: json["addressId"] ?? 0,
      userId: json["userId"] ?? 0,
      title: json["title"] ?? "",
      flatNo: json["flatNo"] ?? "",
      formattedAddress: json["formattedAddress"] ?? "",
      city: json["city"] ?? "",
      state: json["state"] ?? "",
      landmark: json["landmark"] ?? "",
      pincode: json["pincode"] ?? "",
      latitude: (json["latitude"] as num?)?.toDouble() ?? 0,
      longitude: (json["longitude"] as num?)?.toDouble() ?? 0,
      receiverName: json["receiverName"] ?? "",
      receiverPhone: json["receiverPhone"] ?? "",
      isDefault: json["isDefault"] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "addressId": addressId,
      "userId": userId,
      "title": title,
      "flatNo": flatNo,
      "formattedAddress": formattedAddress,
      "city": city,
      "state": state,
      "landmark": landmark,
      "pincode": pincode,
      "latitude": latitude,
      "longitude": longitude,
      "receiverName": receiverName,
      "receiverPhone": receiverPhone,
      "isDefault": isDefault,
    };
  }

  AddressModel copyWith({
    int? addressId,
    int? userId,
    String? title,
    String? flatNo,
    String? formattedAddress,
    String? city,
    String? state,
    String? landmark,
    String? pincode,
    double? latitude,
    double? longitude,
    String? receiverName,
    String? receiverPhone,
    bool? isDefault,
  }) {
    return AddressModel(
      addressId: addressId ?? this.addressId,
      userId: userId ?? this.userId,
      title: title ?? this.title,
      flatNo: flatNo ?? this.flatNo,
      formattedAddress: formattedAddress ?? this.formattedAddress,
      city: city ?? this.city,
      state: state ?? this.state,
      landmark: landmark ?? this.landmark,
      pincode: pincode ?? this.pincode,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      receiverName: receiverName ?? this.receiverName,
      receiverPhone: receiverPhone ?? this.receiverPhone,
      isDefault: isDefault ?? this.isDefault,
    );
  }

  String get shortAddress {
    return [
      flatNo,
      landmark,
      formattedAddress,
    ].where((e) => e.isNotEmpty).join(", ");
  }

  String get fullAddress {
    return [
      flatNo,
      formattedAddress,
      city,
      state,
      pincode,
    ].where((e) => e.isNotEmpty).join(", ");
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }

    return other is AddressModel && other.addressId == addressId;
  }

  @override
  int get hashCode => addressId.hashCode;
}
