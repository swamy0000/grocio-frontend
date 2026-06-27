enum WalletTransactionType {
  credit,
  debit,
  refund,
  cashback,
  bonus,
}

enum WalletTransactionStatus {
  success,
  pending,
  failed,
}

class WalletTransactionModel {
  final int id;

  final WalletTransactionType type;

  final WalletTransactionStatus status;

  final double amount;

  final String title;

  final String description;

  final String source;

  final int? orderId;

  final DateTime createdAt;

  const WalletTransactionModel({
    required this.id,
    required this.type,
    required this.status,
    required this.amount,
    required this.title,
    required this.description,
    required this.source,
    this.orderId,
    required this.createdAt,
  });

  factory WalletTransactionModel.fromJson(
    Map<String, dynamic> json,
  ) {
    return WalletTransactionModel(
      id: json['transactionId'] ?? 0,

      type: _parseType(
        json['type'],
      ),

      status: _parseStatus(
        json['status'],
      ),

      amount:
          (json['amount'] as num?)
                  ?.toDouble() ??
              0,

      title:
          json['title'] ??
              json['description'] ??
              '',

      description:
          json['description'] ?? '',

      source:
          json['source'] ?? '',

      orderId: json['orderId'],

      createdAt: DateTime.tryParse(
            json['createdAt'] ?? '',
          ) ??
          DateTime.now(),
    );
  }

  static WalletTransactionType _parseType(
    String? value,
  ) {
    switch (value) {
      case "DEBIT":
        return WalletTransactionType.debit;

      case "REFUND":
        return WalletTransactionType.refund;

      case "CASHBACK":
        return WalletTransactionType.cashback;

      case "BONUS":
        return WalletTransactionType.bonus;

      default:
        return WalletTransactionType.credit;
    }
  }

  static WalletTransactionStatus _parseStatus(
    String? value,
  ) {
    switch (value) {
      case "FAILED":
        return WalletTransactionStatus.failed;

      case "PENDING":
        return WalletTransactionStatus.pending;

      default:
        return WalletTransactionStatus.success;
    }
  }
}