class UpdateProfileRequest {
  final String name;
  final String phoneNumber;

  const UpdateProfileRequest({
    required this.name,
    required this.phoneNumber,
  });

  Map<String, dynamic> toJson() {
    return {
      "name": name,
      "phoneNumber": phoneNumber,
    };
  }
}