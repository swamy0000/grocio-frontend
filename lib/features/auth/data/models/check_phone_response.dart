class CheckPhoneResponse {
  final bool exists;
  final String message;

  const CheckPhoneResponse({
    required this.exists,
    required this.message,
  });

  factory CheckPhoneResponse.fromJson(Map<String, dynamic> json) {
    return CheckPhoneResponse(
      exists: json['exists'] as bool,
      message: json['message'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'exists': exists,
      'message': message,
    };
  }
}