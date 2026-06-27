class MapResult {
  const MapResult({
    required this.latitude,
    required this.longitude,
    required this.formattedAddress,
    required this.city,
    required this.state,
    required this.pincode,
    this.placeId,
  });

  final double latitude;

  final double longitude;

  final String formattedAddress;

  final String city;

  final String state;

  final String pincode;

  final String? placeId;

  MapResult copyWith({
    double? latitude,
    double? longitude,
    String? formattedAddress,
    String? city,
    String? state,
    String? pincode,
    String? placeId,
  }) {
    return MapResult(
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      formattedAddress: formattedAddress ?? this.formattedAddress,
      city: city ?? this.city,
      state: state ?? this.state,
      pincode: pincode ?? this.pincode,
      placeId: placeId ?? this.placeId,
    );
  }

  @override
  String toString() {
    return formattedAddress;
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is MapResult &&
          latitude == other.latitude &&
          longitude == other.longitude;

  @override
  int get hashCode => Object.hash(latitude, longitude);
}
