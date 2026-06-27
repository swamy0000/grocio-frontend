class StringUtil {
  StringUtil._();

  static String capitalize(String value) {
    if (value.isEmpty) return value;
    return value[0].toUpperCase() + value.substring(1);
  }

  static String truncate(String value, int length) {
    if (value.length <= length) return value;
    return '${value.substring(0, length)}...';
  }

  static String formatCurrency(double amount) {
    return '\₹${amount.toStringAsFixed(2)}';
  }

  static String formatNumber(int number) {
    return number.toString().replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'),
      (Match m) => ',',
    );
  }

  static String formatPhoneNumber(String phoneNumber) {
    final digits = phoneNumber.replaceAll(RegExp(r'[^\d]'), '');
    if (digits.length >= 10) {
      return '+${digits.substring(0, digits.length - 10)} ${digits.substring(digits.length - 10, digits.length - 7)} ${digits.substring(digits.length - 7, digits.length - 4)} ${digits.substring(digits.length - 4)}';
    }
    return phoneNumber;
  }

  static bool isNullOrEmpty(String? value) {
    return value == null || value.isEmpty;
  }

  static String removeSpaces(String value) {
    return value.replaceAll(' ', '');
  }

  static String camelCaseToSnakeCase(String value) {
    return value
        .replaceAllMapped(
          RegExp(r'[A-Z]'),
          (Match m) => '_${m.group(0)!.toLowerCase()}',
        )
        .replaceFirst(RegExp(r'^_'), '');
  }
}
