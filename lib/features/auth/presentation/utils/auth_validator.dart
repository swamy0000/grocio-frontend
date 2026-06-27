class AuthValidator {
  AuthValidator._();

  static String? validatePhone(String phone) {
    phone = phone.trim();

    if (phone.isEmpty) {
      return "Phone number is required";
    }

    if (phone.length != 10) {
      return "Enter a valid 10-digit mobile number";
    }

    return null;
  }

  static String? validateName(String name) {
    if (name.trim().isEmpty) {
      return "Name is required";
    }

    if (name.trim().length < 3) {
      return "Enter your full name";
    }

    return null;
  }

  static String? validateEmail(String email) {
    if (email.isEmpty) return null;

    final regex = RegExp(
      r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$',
    );

    if (!regex.hasMatch(email)) {
      return "Invalid email address";
    }

    return null;
  }

  static String? validatePin(String pin) {
    if (pin.isEmpty) {
      return "PIN is required";
    }

    if (pin.length != 4) {
      return "PIN should contain 4 digits";
    }

    return null;
  }

  static String? validateConfirmPin(
    String pin,
    String confirmPin,
  ) {
    if (confirmPin.isEmpty) {
      return "Confirm your PIN";
    }

    if (pin != confirmPin) {
      return "PIN doesn't match";
    }

    return null;
  }
}