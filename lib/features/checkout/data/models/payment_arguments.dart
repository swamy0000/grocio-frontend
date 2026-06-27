class PaymentArguments {
  const PaymentArguments({
    required this.addressId,
    required this.payableAmount,
  });

  final int addressId;

  final double payableAmount;
}