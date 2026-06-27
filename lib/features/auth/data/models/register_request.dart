class RegisterRequest {
  final String name;
  final String phoneNumber;
  final String pin;
  final String? email;

  const RegisterRequest({
    required this.name,
    required this.phoneNumber,
    required this.pin,
    this.email,
  });

  factory RegisterRequest.fromJson(Map<String, dynamic> json) {
    return RegisterRequest(
      name: json['name'] as String,
      phoneNumber: json['phoneNumber'] as String,
      pin: json['pin'] as String,
      email: json['email'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'phoneNumber': phoneNumber,
      'pin': pin,
      'email': email,
    };
  }
}