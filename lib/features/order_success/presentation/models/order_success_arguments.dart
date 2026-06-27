class OrderSuccessArguments {
  const OrderSuccessArguments({
    required this.orderNumber,
    required this.amount,
    required this.paymentMethod,
  });

  final String orderNumber;

  final double amount;

  final String paymentMethod;
}