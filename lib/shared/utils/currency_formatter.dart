class CurrencyFormatter {
  CurrencyFormatter._();

  static String format(
    double value,
  ) {
    return "₹${value.toStringAsFixed(2)}";
  }

  static String compact(
    double value,
  ) {
    if (value >= 100000) {
      return "₹${(value / 100000).toStringAsFixed(1)}L";
    }

    if (value >= 1000) {
      return "₹${(value / 1000).toStringAsFixed(1)}K";
    }

    return format(value);
  }
}