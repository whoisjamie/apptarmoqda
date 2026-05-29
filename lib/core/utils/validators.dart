abstract final class Validators {
  static bool isUzbekPhone(String value) {
    return RegExp(r'^\+998\d{9}$').hasMatch(value.trim());
  }

  static bool isStrongEnoughPassword(String value) {
    return value.length >= 8;
  }

  static bool isRequired(String value) {
    return value.trim().isNotEmpty;
  }
}
