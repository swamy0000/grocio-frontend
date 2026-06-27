class BannerModel {
  final int bannerId;
  final String title;
  final String subtitle;
  final String buttonText;
  final String imageUrl;
  final String redirectType;
  final int redirectId;

  const BannerModel({
    required this.bannerId,
    required this.title,
    required this.subtitle,
    required this.buttonText,
    required this.imageUrl,
    required this.redirectType,
    required this.redirectId,
  });

  factory BannerModel.fromJson(Map<String, dynamic> json) {
    return BannerModel(
      bannerId: json['bannerId'] ?? 0,
      title: json['title'] ?? '',
      subtitle: json['subtitle'] ?? '',
      buttonText: json['buttonText'] ?? '',
      imageUrl: json['imageUrl'] ?? '',
      redirectType: json['redirectType'] ?? '',
      redirectId: json['redirectId'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'bannerId': bannerId,
      'title': title,
      'subtitle': subtitle,
      'buttonText': buttonText,
      'imageUrl': imageUrl,
      'redirectType': redirectType,
      'redirectId': redirectId,
    };
  }
}