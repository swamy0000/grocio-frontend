enum CheckoutFlowStatus {
  success,
  failed,
  cancelled,
}

class CheckoutFlowResult {
  const CheckoutFlowResult({
    required this.status,
    this.message,
  });

  final CheckoutFlowStatus status;
  final String? message;

  bool get isSuccess =>
      status == CheckoutFlowStatus.success;

  bool get isFailed =>
      status == CheckoutFlowStatus.failed;

  bool get isCancelled =>
      status == CheckoutFlowStatus.cancelled;
}