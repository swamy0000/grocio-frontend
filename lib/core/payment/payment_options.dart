class PaymentOptions {
  const PaymentOptions({
    required this.key,
    required this.orderId,
    required this.amount,
    required this.currency,
    required this.customerName,
    required this.customerContact,
    this.customerEmail,
    this.description = "Grocio Order",
  });

  final String key;

  final String orderId;

  final double amount;

  final String currency;

  final String customerName;

  final String customerContact;

  final String? customerEmail;

  final String description;
}