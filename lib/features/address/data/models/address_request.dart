class AddressRequest {
  const AddressRequest({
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
    this.placeId,
  });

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

  final String? placeId;

  Map<String, dynamic> toJson() {
    return {
      "userId": userId,
      "title": title,
      "flatNo": flatNo,
      "formattedAddress": formattedAddress,
      "city": city,
      "state": state,
      "placeId": placeId,
      "latitude": latitude,
      "longitude": longitude,
      "landmark": landmark,
      "receiverName": receiverName,
      "receiverPhone": receiverPhone,
      "isDefault": isDefault,
      "pincode": pincode,
    };
  }

  AddressRequest copyWith({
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
    String? placeId,
  }) {
    return AddressRequest(
      userId: userId ?? this.userId,
      title: title ?? this.title,
      flatNo: flatNo ?? this.flatNo,
      formattedAddress:
          formattedAddress ?? this.formattedAddress,
      city: city ?? this.city,
      state: state ?? this.state,
      landmark: landmark ?? this.landmark,
      pincode: pincode ?? this.pincode,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      receiverName:
          receiverName ?? this.receiverName,
      receiverPhone:
          receiverPhone ?? this.receiverPhone,
      isDefault: isDefault ?? this.isDefault,
      placeId: placeId ?? this.placeId,
    );
  }
}