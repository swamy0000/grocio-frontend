 enum PaymentStatus {
  success,
  failed,
  cancelled,
}

class PaymentResult {
  const PaymentResult({
    required this.status,
    this.paymentId,
    this.orderId,
    this.signature,
    this.errorCode,
    this.errorMessage,
    this.walletName,
  });

  final PaymentStatus status;

  final String? paymentId;

  final String? orderId;

  final String? signature;

  final int? errorCode;

  final String? errorMessage;

  final String? walletName;

  bool get isSuccess =>
      status == PaymentStatus.success;

  bool get isFailed =>
      status == PaymentStatus.failed;

  bool get isCancelled =>
      status == PaymentStatus.cancelled;
}