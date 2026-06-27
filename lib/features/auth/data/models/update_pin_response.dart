class UpdatePinResponse {
  final bool success;
  final String message;

  const UpdatePinResponse({
    required this.success,
    required this.message,
  });

  factory UpdatePinResponse.fromJson(Map<String, dynamic> json) {
    return UpdatePinResponse(
      success: json['success'] as bool,
      message: json['message'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
    };
  }
}