class AddressResult {
  const AddressResult({
    required this.formattedAddress,
    required this.city,
    required this.state,
    required this.pincode,
    required this.country,
    required this.latitude,
    required this.longitude,
  });

  final String formattedAddress;
  final String city;
  final String state;
  final String pincode;
  final String country;

  final double latitude;
  final double longitude;
}