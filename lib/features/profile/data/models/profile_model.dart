class ProfileModel {
  final int userId;
  final String name;
  final String phoneNumber;
  final String email;
  final String? profileImageUrl;
  final double walletBalance;
  final int streakCount;
  final String pin;
  final DateTime createdAt;
  final DateTime updatedAt;

  const ProfileModel({
    required this.userId,
    required this.name,
    required this.phoneNumber,
    required this.email,
    this.profileImageUrl,
    required this.walletBalance,
    required this.streakCount,
    required this.pin,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ProfileModel.fromJson(
    Map<String, dynamic> json,
  ) {
    return ProfileModel(
      userId: json["userId"] ?? 0,
      name: json["name"] ?? "",
      phoneNumber: json["phoneNumber"] ?? "",
      email: json["email"] ?? "",
      profileImageUrl: json["profileImageUrl"],
      walletBalance:
          (json["walletBalance"] as num?)?.toDouble() ?? 0,
      streakCount: json["streakCount"] ?? 0,
      pin: json["pin"] ?? "",
      createdAt: DateTime.tryParse(
            json["createdAt"] ?? "",
          ) ??
          DateTime.now(),
      updatedAt: DateTime.tryParse(
            json["updatedAt"] ?? "",
          ) ??
          DateTime.now(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "userId": userId,
      "name": name,
      "phoneNumber": phoneNumber,
      "email": email,
      "profileImageUrl": profileImageUrl,
      "walletBalance": walletBalance,
      "streakCount": streakCount,
      "pin": pin,
      "createdAt": createdAt.toIso8601String(),
      "updatedAt": updatedAt.toIso8601String(),
    };
  }

  ProfileModel copyWith({
    String? name,
    String? phoneNumber,
    String? email,
    String? profileImageUrl,
    double? walletBalance,
    int? streakCount,
  }) {
    return ProfileModel(
      userId: userId,
      name: name ?? this.name,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      email: email ?? this.email,
      profileImageUrl:
          profileImageUrl ?? this.profileImageUrl,
      walletBalance:
          walletBalance ?? this.walletBalance,
      streakCount:
          streakCount ?? this.streakCount,
      pin: pin,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}