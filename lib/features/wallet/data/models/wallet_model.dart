class WalletModel {
  final int userId;
  final double balance;
  final double lifetimeCashback;
  final double totalAdded;
  final double totalSpent;

  const WalletModel({
    required this.userId,
    required this.balance,
    required this.lifetimeCashback,
    required this.totalAdded,
    required this.totalSpent,
  });

  factory WalletModel.fromJson(
    Map<String, dynamic> json,
  ) {
    return WalletModel(
      userId: json['userId'] ?? 0,
      balance:
          (json['balance'] as num?)?.toDouble() ??
              (json['walletBalance'] as num?)?.toDouble() ??
              0,
      lifetimeCashback:
          (json['lifetimeCashback'] as num?)
                  ?.toDouble() ??
              0,
      totalAdded:
          (json['totalAdded'] as num?)
                  ?.toDouble() ??
              0,
      totalSpent:
          (json['totalSpent'] as num?)
                  ?.toDouble() ??
              0,
    );
  }

  WalletModel copyWith({
    int? userId,
    double? balance,
    double? lifetimeCashback,
    double? totalAdded,
    double? totalSpent,
  }) {
    return WalletModel(
      userId: userId ?? this.userId,
      balance: balance ?? this.balance,
      lifetimeCashback:
          lifetimeCashback ??
              this.lifetimeCashback,
      totalAdded:
          totalAdded ?? this.totalAdded,
      totalSpent:
          totalSpent ?? this.totalSpent,
    );
  }
}