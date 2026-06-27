class LoginRequest {
  final String phoneNumber;
  final String pin;

  const LoginRequest({
    required this.phoneNumber,
    required this.pin,
  });

  factory LoginRequest.fromJson(Map<String, dynamic> json) {
    return LoginRequest(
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