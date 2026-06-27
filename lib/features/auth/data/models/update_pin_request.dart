class UpdatePinRequest {
  final String phoneNumber;
  final String pin;

  const UpdatePinRequest({
    required this.phoneNumber,
    required this.pin,
  });

  factory UpdatePinRequest.fromJson(Map<String, dynamic> json) {
    return UpdatePinRequest(
      phoneNumber: json['phoneNumber'] as String,
      pin: json['pin'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'phoneNumber': phoneNumber,
      'pin': pin,
    };
  }
}