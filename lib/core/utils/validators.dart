abstract final class Validators {
  static bool isUzbekPhone(String value) {
    return RegExp(r'^\+998\d{9}$').hasMatch(normalizeUzbekPhone(value));
  }

  static String normalizeUzbekPhone(String value) {
    final digits = value.replaceAll(RegExp(r'\D'), '');
    if (digits.length == 9) {
      return '+998$digits';
    }
    if (digits.length == 12 && digits.startsWith('998')) {
      return '+$digits';
    }
    return value.trim();
  }

  static bool isOtp(String value) {
    return RegExp(r'^\d{6}$').hasMatch(value.trim());
  }

  static bool isUsername(String value) {
    return RegExp(r'^[a-zA-Z0-9_]{3,}$').hasMatch(value.trim());
  }

  static bool isStrongEnoughPassword(String value) {
    return value.length >= 8;
  }

  static bool isPasswordConfirmation(String password, String confirmation) {
    return password == confirmation && isStrongEnoughPassword(password);
  }

  static bool isRequired(String value) {
    return value.trim().isNotEmpty;
  }
}
