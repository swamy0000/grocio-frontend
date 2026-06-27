import 'profile_model.dart';

class UpdateProfileResponse {
  final bool success;
  final String message;
  final ProfileModel profile;

  const UpdateProfileResponse({
    required this.success,
    required this.message,
    required this.profile,
  });

  factory UpdateProfileResponse.fromJson(
    Map<String, dynamic> json,
  ) {
    return UpdateProfileResponse(
      success: json["success"] ?? false,
      message: json["message"] ?? "",
      profile: ProfileModel.fromJson(
        json["user"],
      ),
    );
  }
}