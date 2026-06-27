class HomeHeaderModel {
  final String userName;

  final String deliveryTime;

  final String addressTitle;

  final String addressSubtitle;

  final int notificationCount;

  final String? profileImage;

  const HomeHeaderModel({
    required this.userName,
    required this.deliveryTime,
    required this.addressTitle,
    required this.addressSubtitle,
    required this.notificationCount,
    this.profileImage,
  });

  HomeHeaderModel copyWith({
    String? userName,
    String? deliveryTime,
    String? addressTitle,
    String? addressSubtitle,
    int? notificationCount,
    String? profileImage,
  }) {
    return HomeHeaderModel(
      userName: userName ?? this.userName,
      deliveryTime: deliveryTime ?? this.deliveryTime,
      addressTitle: addressTitle ?? this.addressTitle,
      addressSubtitle: addressSubtitle ?? this.addressSubtitle,
      notificationCount:
          notificationCount ?? this.notificationCount,
      profileImage: profileImage ?? this.profileImage,
    );
  }
}