

class CheckPhoneRequest {
  final String phoneNumber;

  const CheckPhoneRequest({
    required this.phoneNumber,
  });

  factory CheckPhoneRequest.fromJson(Map<String, dynamic> json) {
    return CheckPhoneRequest(
      phoneNumber: json['phoneNumber'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'phoneNumber': phoneNumber,
    };
  }
}