class LoginResponse {
  final bool success;
  final String message;
  final String token;
  final int userId;
  final String name;

  const LoginResponse({
    required this.success,
    required this.message,
    required this.token,
    required this.userId,
    required this.name,
  });

  factory LoginResponse.fromJson(Map<String, dynamic> json) {
    return LoginResponse(
      success: json['success'] as bool,
      message: json['message'] as String,
      token: json['token'] as String,
      userId: json['userId'] as int,
      name: json['name'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
      'token': token,
      'userId': userId,
      'name': name,
    };
  }
}