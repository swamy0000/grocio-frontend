class AddressActionResponse {
  const AddressActionResponse({
    required this.success,
    required this.message,
  });

  final bool success;
  final String message;

  factory AddressActionResponse.fromJson(
    Map<String, dynamic> json,
  ) {
    return AddressActionResponse(
      success: json["success"] ?? false,
      message: json["message"]?.toString() ?? "",
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "success": success,
      "message": message,
    };
  }
}