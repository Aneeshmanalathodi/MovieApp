class ValidationUtils {
  static bool isNullOrEmpty(String? str) {
    return str == null || str.isEmpty;
  }

  static bool isNumeric(String? str) {
    if (str == null) return false;
    return double.tryParse(str) != null;
  }

  static bool isInteger(String? str) {
    if (str == null) return false;
    return int.tryParse(str) != null;
  }

  static bool isWithinRange(double value, double min, double max) {
    return value >= min && value <= max;
  }

  static bool isFutureDate(DateTime date) {
    return date.isAfter(DateTime.now());
  }

  static bool isPastDate(DateTime date) {
    return date.isBefore(DateTime.now());
  }
}